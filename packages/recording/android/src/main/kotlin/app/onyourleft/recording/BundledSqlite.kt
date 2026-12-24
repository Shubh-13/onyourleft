package app.onyourleft.recording

import android.content.Context
import java.io.File

/**
 * Loads the same `libsqlite3.so` that `package:sqlite3` bundles into the APK,
 * then talks to it through `liboyl_sqlite.so`. Platform
 * `android.database.sqlite` is never used.
 */
internal object BundledSqlite {
    const val OPEN_READWRITE = 0x00000002
    const val OPEN_FULLMUTEX = 0x00010000
    const val ROW = 100
    const val DONE = 101
    const val NULL = 5

    @Volatile
    private var loaded = false

    fun ensureLoaded(context: Context) {
        if (loaded) {
            return
        }
        synchronized(this) {
            if (loaded) {
                return
            }
            loadSqliteLibrary(context)
            System.loadLibrary("oyl_sqlite")
            nativeEnsureLoaded()
            loaded = true
        }
    }

    fun libVersion(): String = nativeLibVersion() ?: "unknown"

    private fun loadSqliteLibrary(context: Context) {
        try {
            System.loadLibrary("sqlite3")
            return
        } catch (_: UnsatisfiedLinkError) {
            // Fall through to an explicit native-library-dir load.
        }
        val candidate = File(context.applicationInfo.nativeLibraryDir, "libsqlite3.so")
        if (candidate.exists()) {
            System.load(candidate.absolutePath)
            return
        }
        throw RecordingFault(
            "storage",
            "Bundled libsqlite3.so from package:sqlite3 is not in the APK.",
        )
    }

    @JvmStatic external fun nativeEnsureLoaded(): Boolean
    @JvmStatic external fun nativeLibVersion(): String?
    @JvmStatic external fun nativeOpen(path: String, flags: Int): Long
    @JvmStatic external fun nativeClose(handle: Long)
    @JvmStatic external fun nativeErrmsg(handle: Long): String
    @JvmStatic external fun nativeExec(handle: Long, sql: String)
    @JvmStatic external fun nativePrepare(handle: Long, sql: String): Long
    @JvmStatic external fun nativeBindNull(stmt: Long, index: Int)
    @JvmStatic external fun nativeBindInt64(stmt: Long, index: Int, value: Long)
    @JvmStatic external fun nativeBindDouble(stmt: Long, index: Int, value: Double)
    @JvmStatic external fun nativeBindText(stmt: Long, index: Int, value: String)
    @JvmStatic external fun nativeStep(stmt: Long): Int
    @JvmStatic external fun nativeReset(stmt: Long)
    @JvmStatic external fun nativeFinalize(stmt: Long)
    @JvmStatic external fun nativeColumnCount(stmt: Long): Int
    @JvmStatic external fun nativeColumnType(stmt: Long, index: Int): Int
    @JvmStatic external fun nativeColumnInt64(stmt: Long, index: Int): Long
    @JvmStatic external fun nativeColumnDouble(stmt: Long, index: Int): Double
    @JvmStatic external fun nativeColumnText(stmt: Long, index: Int): String?
    @JvmStatic external fun nativeColumnName(stmt: Long, index: Int): String
    @JvmStatic external fun nativeChanges(handle: Long): Int
    @JvmStatic external fun nativeLastInsertRowid(handle: Long): Long
}

internal class SqliteConnection(private val handle: Long) {
    fun exec(sql: String) {
        BundledSqlite.nativeExec(handle, sql)
    }

    fun execute(sql: String, bind: (SqliteStatement) -> Unit = {}) {
        prepare(sql).use { statement ->
            bind(statement)
            statement.stepDone()
        }
    }

    fun query(sql: String, bind: (SqliteStatement) -> Unit = {}): List<SqliteRow> {
        prepare(sql).use { statement ->
            bind(statement)
            val rows = mutableListOf<SqliteRow>()
            while (statement.stepRow()) {
                rows.add(statement.currentRow())
            }
            return rows
        }
    }

    fun queryOne(sql: String, bind: (SqliteStatement) -> Unit = {}): SqliteRow? {
        return query(sql, bind).firstOrNull()
    }

    fun lastInsertRowid(): Long = BundledSqlite.nativeLastInsertRowid(handle)

    fun close() {
        BundledSqlite.nativeClose(handle)
    }

    private fun prepare(sql: String): SqliteStatement {
        val stmt = BundledSqlite.nativePrepare(handle, sql)
        return SqliteStatement(stmt)
    }
}

internal class SqliteStatement(private val stmt: Long) : AutoCloseable {
    fun bindNull(index: Int) = BundledSqlite.nativeBindNull(stmt, index)

    fun bindLong(index: Int, value: Long) = BundledSqlite.nativeBindInt64(stmt, index, value)

    fun bindInt(index: Int, value: Int) = bindLong(index, value.toLong())

    fun bindDouble(index: Int, value: Double) = BundledSqlite.nativeBindDouble(stmt, index, value)

    fun bindText(index: Int, value: String) = BundledSqlite.nativeBindText(stmt, index, value)

    fun bindNullableLong(index: Int, value: Long?) {
        if (value == null) bindNull(index) else bindLong(index, value)
    }

    fun bindNullableInt(index: Int, value: Int?) {
        if (value == null) bindNull(index) else bindInt(index, value)
    }

    fun bindNullableDouble(index: Int, value: Double?) {
        if (value == null) bindNull(index) else bindDouble(index, value)
    }

    fun stepRow(): Boolean {
        val rc = BundledSqlite.nativeStep(stmt)
        return when (rc) {
            BundledSqlite.ROW -> true
            BundledSqlite.DONE -> false
            else -> throw RecordingFault("storage", "SQLite step failed ($rc)")
        }
    }

    fun stepDone() {
        val rc = BundledSqlite.nativeStep(stmt)
        if (rc != BundledSqlite.DONE && rc != BundledSqlite.ROW) {
            throw RecordingFault("storage", "SQLite step failed ($rc)")
        }
    }

    fun currentRow(): SqliteRow {
        val count = BundledSqlite.nativeColumnCount(stmt)
        val values = LinkedHashMap<String, Any?>(count)
        for (i in 0 until count) {
            val name = BundledSqlite.nativeColumnName(stmt, i)
            values[name] = when (BundledSqlite.nativeColumnType(stmt, i)) {
                BundledSqlite.NULL -> null
                1 -> BundledSqlite.nativeColumnInt64(stmt, i) // INTEGER
                2 -> BundledSqlite.nativeColumnDouble(stmt, i) // FLOAT
                else -> BundledSqlite.nativeColumnText(stmt, i)
            }
        }
        return SqliteRow(values)
    }

    override fun close() {
        BundledSqlite.nativeFinalize(stmt)
    }
}

internal class SqliteRow(private val values: Map<String, Any?>) {
    fun string(name: String): String = values.getValue(name) as String

    fun stringOrNull(name: String): String? = values[name] as String?

    fun long(name: String): Long = (values.getValue(name) as Number).toLong()

    fun longOrNull(name: String): Long? = (values[name] as Number?)?.toLong()

    fun int(name: String): Int = long(name).toInt()

    fun intOrNull(name: String): Int? = longOrNull(name)?.toInt()

    fun double(name: String): Double = (values.getValue(name) as Number).toDouble()

    fun doubleOrNull(name: String): Double? = (values[name] as Number?)?.toDouble()
}
