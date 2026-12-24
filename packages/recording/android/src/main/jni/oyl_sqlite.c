#include <dlfcn.h>
#include <jni.h>
#include <stdint.h>
#include <stdlib.h>

#define SQLITE_OK 0
#define SQLITE_ROW 100
#define SQLITE_DONE 101

typedef struct sqlite3 sqlite3;
typedef struct sqlite3_stmt sqlite3_stmt;

static void *sqlite_handle = NULL;

static int (*p_open_v2)(const char *, sqlite3 **, int, const char *);
static int (*p_close_v2)(sqlite3 *);
static const char *(*p_errmsg)(sqlite3 *);
static int (*p_exec)(sqlite3 *, const char *, void *, void *, char **);
static void (*p_free)(void *);
static int (*p_prepare_v2)(sqlite3 *, const char *, int, sqlite3_stmt **, const char **);
static int (*p_bind_null)(sqlite3_stmt *, int);
static int (*p_bind_int64)(sqlite3_stmt *, int, int64_t);
static int (*p_bind_double)(sqlite3_stmt *, int, double);
static int (*p_bind_text)(sqlite3_stmt *, int, const char *, int, void (*)(void *));
static int (*p_step)(sqlite3_stmt *);
static int (*p_reset)(sqlite3_stmt *);
static int (*p_finalize)(sqlite3_stmt *);
static int (*p_column_count)(sqlite3_stmt *);
static int (*p_column_type)(sqlite3_stmt *, int);
static int64_t (*p_column_int64)(sqlite3_stmt *, int);
static double (*p_column_double)(sqlite3_stmt *, int);
static const unsigned char *(*p_column_text)(sqlite3_stmt *, int);
static const char *(*p_column_name)(sqlite3_stmt *, int);
static int (*p_changes)(sqlite3 *);
static int64_t (*p_last_insert_rowid)(sqlite3 *);
static const char *(*p_libversion)(void);

static void *sym(const char *name) {
    void *found = dlsym(RTLD_DEFAULT, name);
    if (found == NULL && sqlite_handle != NULL) {
        found = dlsym(sqlite_handle, name);
    }
    return found;
}

static int load_sqlite(void) {
    if (p_open_v2 != NULL) {
        return 1;
    }
    sqlite_handle = dlopen("libsqlite3.so", RTLD_NOW);
    p_open_v2 = (int (*)(const char *, sqlite3 **, int, const char *))sym("sqlite3_open_v2");
    p_close_v2 = (int (*)(sqlite3 *))sym("sqlite3_close_v2");
    p_errmsg = (const char *(*)(sqlite3 *))sym("sqlite3_errmsg");
    p_exec = (int (*)(sqlite3 *, const char *, void *, void *, char **))sym("sqlite3_exec");
    p_free = (void (*)(void *))sym("sqlite3_free");
    p_prepare_v2 = (int (*)(sqlite3 *, const char *, int, sqlite3_stmt **, const char **))sym("sqlite3_prepare_v2");
    p_bind_null = (int (*)(sqlite3_stmt *, int))sym("sqlite3_bind_null");
    p_bind_int64 = (int (*)(sqlite3_stmt *, int, int64_t))sym("sqlite3_bind_int64");
    p_bind_double = (int (*)(sqlite3_stmt *, int, double))sym("sqlite3_bind_double");
    p_bind_text = (int (*)(sqlite3_stmt *, int, const char *, int, void (*)(void *)))sym("sqlite3_bind_text");
    p_step = (int (*)(sqlite3_stmt *))sym("sqlite3_step");
    p_reset = (int (*)(sqlite3_stmt *))sym("sqlite3_reset");
    p_finalize = (int (*)(sqlite3_stmt *))sym("sqlite3_finalize");
    p_column_count = (int (*)(sqlite3_stmt *))sym("sqlite3_column_count");
    p_column_type = (int (*)(sqlite3_stmt *, int))sym("sqlite3_column_type");
    p_column_int64 = (int64_t (*)(sqlite3_stmt *, int))sym("sqlite3_column_int64");
    p_column_double = (double (*)(sqlite3_stmt *, int))sym("sqlite3_column_double");
    p_column_text = (const unsigned char *(*)(sqlite3_stmt *, int))sym("sqlite3_column_text");
    p_column_name = (const char *(*)(sqlite3_stmt *, int))sym("sqlite3_column_name");
    p_changes = (int (*)(sqlite3 *))sym("sqlite3_changes");
    p_last_insert_rowid = (int64_t (*)(sqlite3 *))sym("sqlite3_last_insert_rowid");
    p_libversion = (const char *(*)(void))sym("sqlite3_libversion");
    return p_open_v2 != NULL && p_prepare_v2 != NULL && p_step != NULL && p_exec != NULL;
}

static void throw_state(JNIEnv *env, const char *message) {
    jclass cls = (*env)->FindClass(env, "java/lang/IllegalStateException");
    if (cls != NULL) {
        (*env)->ThrowNew(env, cls, message);
    }
}

JNIEXPORT jboolean JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeEnsureLoaded(JNIEnv *env, jclass clazz) {
    (void)clazz;
    if (!load_sqlite()) {
        throw_state(env, "Unable to load bundled libsqlite3.so");
        return JNI_FALSE;
    }
    return JNI_TRUE;
}

JNIEXPORT jstring JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeLibVersion(JNIEnv *env, jclass clazz) {
    (void)clazz;
    if (!load_sqlite() || p_libversion == NULL) {
        return NULL;
    }
    return (*env)->NewStringUTF(env, p_libversion());
}

JNIEXPORT jlong JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeOpen(JNIEnv *env, jclass clazz, jstring path, jint flags) {
    (void)clazz;
    if (!load_sqlite()) {
        throw_state(env, "Unable to load bundled libsqlite3.so");
        return 0;
    }
    const char *cpath = (*env)->GetStringUTFChars(env, path, NULL);
    sqlite3 *db = NULL;
    int rc = p_open_v2(cpath, &db, flags, NULL);
    (*env)->ReleaseStringUTFChars(env, path, cpath);
    if (rc != SQLITE_OK || db == NULL) {
        if (db != NULL) {
            p_close_v2(db);
        }
        throw_state(env, "sqlite3_open_v2 failed");
        return 0;
    }
    return (jlong)(intptr_t)db;
}

JNIEXPORT void JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeClose(JNIEnv *env, jclass clazz, jlong handle) {
    (void)env;
    (void)clazz;
    if (handle != 0 && p_close_v2 != NULL) {
        p_close_v2((sqlite3 *)(intptr_t)handle);
    }
}

JNIEXPORT jstring JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeErrmsg(JNIEnv *env, jclass clazz, jlong handle) {
    (void)clazz;
    if (handle == 0 || p_errmsg == NULL) {
        return (*env)->NewStringUTF(env, "sqlite closed");
    }
    return (*env)->NewStringUTF(env, p_errmsg((sqlite3 *)(intptr_t)handle));
}

JNIEXPORT void JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeExec(JNIEnv *env, jclass clazz, jlong handle, jstring sql) {
    (void)clazz;
    sqlite3 *db = (sqlite3 *)(intptr_t)handle;
    const char *csql = (*env)->GetStringUTFChars(env, sql, NULL);
    char *errmsg = NULL;
    int rc = p_exec(db, csql, NULL, NULL, &errmsg);
    (*env)->ReleaseStringUTFChars(env, sql, csql);
    if (rc != SQLITE_OK) {
        const char *message = errmsg != NULL ? errmsg : p_errmsg(db);
        throw_state(env, message);
        if (errmsg != NULL) {
            p_free(errmsg);
        }
    }
}

JNIEXPORT jlong JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativePrepare(JNIEnv *env, jclass clazz, jlong handle, jstring sql) {
    (void)clazz;
    sqlite3 *db = (sqlite3 *)(intptr_t)handle;
    const char *csql = (*env)->GetStringUTFChars(env, sql, NULL);
    sqlite3_stmt *stmt = NULL;
    int rc = p_prepare_v2(db, csql, -1, &stmt, NULL);
    (*env)->ReleaseStringUTFChars(env, sql, csql);
    if (rc != SQLITE_OK || stmt == NULL) {
        throw_state(env, p_errmsg(db));
        return 0;
    }
    return (jlong)(intptr_t)stmt;
}

JNIEXPORT void JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeBindNull(JNIEnv *env, jclass clazz, jlong stmt, jint index) {
    (void)env;
    (void)clazz;
    p_bind_null((sqlite3_stmt *)(intptr_t)stmt, index);
}

JNIEXPORT void JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeBindInt64(JNIEnv *env, jclass clazz, jlong stmt, jint index, jlong value) {
    (void)env;
    (void)clazz;
    p_bind_int64((sqlite3_stmt *)(intptr_t)stmt, index, (int64_t)value);
}

JNIEXPORT void JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeBindDouble(JNIEnv *env, jclass clazz, jlong stmt, jint index, jdouble value) {
    (void)env;
    (void)clazz;
    p_bind_double((sqlite3_stmt *)(intptr_t)stmt, index, value);
}

JNIEXPORT void JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeBindText(JNIEnv *env, jclass clazz, jlong stmt, jint index, jstring value) {
    (void)clazz;
    const char *ctext = (*env)->GetStringUTFChars(env, value, NULL);
    p_bind_text((sqlite3_stmt *)(intptr_t)stmt, index, ctext, -1, (void (*)(void *))(intptr_t)-1);
    (*env)->ReleaseStringUTFChars(env, value, ctext);
}

JNIEXPORT jint JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeStep(JNIEnv *env, jclass clazz, jlong stmt) {
    (void)env;
    (void)clazz;
    return p_step((sqlite3_stmt *)(intptr_t)stmt);
}

JNIEXPORT void JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeReset(JNIEnv *env, jclass clazz, jlong stmt) {
    (void)env;
    (void)clazz;
    p_reset((sqlite3_stmt *)(intptr_t)stmt);
}

JNIEXPORT void JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeFinalize(JNIEnv *env, jclass clazz, jlong stmt) {
    (void)env;
    (void)clazz;
    if (stmt != 0) {
        p_finalize((sqlite3_stmt *)(intptr_t)stmt);
    }
}

JNIEXPORT jint JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeColumnCount(JNIEnv *env, jclass clazz, jlong stmt) {
    (void)env;
    (void)clazz;
    return p_column_count((sqlite3_stmt *)(intptr_t)stmt);
}

JNIEXPORT jint JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeColumnType(JNIEnv *env, jclass clazz, jlong stmt, jint index) {
    (void)env;
    (void)clazz;
    return p_column_type((sqlite3_stmt *)(intptr_t)stmt, index);
}

JNIEXPORT jlong JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeColumnInt64(JNIEnv *env, jclass clazz, jlong stmt, jint index) {
    (void)env;
    (void)clazz;
    return (jlong)p_column_int64((sqlite3_stmt *)(intptr_t)stmt, index);
}

JNIEXPORT jdouble JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeColumnDouble(JNIEnv *env, jclass clazz, jlong stmt, jint index) {
    (void)env;
    (void)clazz;
    return p_column_double((sqlite3_stmt *)(intptr_t)stmt, index);
}

JNIEXPORT jstring JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeColumnText(JNIEnv *env, jclass clazz, jlong stmt, jint index) {
    (void)clazz;
    const unsigned char *text = p_column_text((sqlite3_stmt *)(intptr_t)stmt, index);
    if (text == NULL) {
        return NULL;
    }
    return (*env)->NewStringUTF(env, (const char *)text);
}

JNIEXPORT jstring JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeColumnName(JNIEnv *env, jclass clazz, jlong stmt, jint index) {
    (void)clazz;
    const char *name = p_column_name((sqlite3_stmt *)(intptr_t)stmt, index);
    return (*env)->NewStringUTF(env, name == NULL ? "" : name);
}

JNIEXPORT jint JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeChanges(JNIEnv *env, jclass clazz, jlong handle) {
    (void)env;
    (void)clazz;
    return p_changes((sqlite3 *)(intptr_t)handle);
}

JNIEXPORT jlong JNICALL
Java_app_onyourleft_recording_BundledSqlite_nativeLastInsertRowid(JNIEnv *env, jclass clazz, jlong handle) {
    (void)env;
    (void)clazz;
    return (jlong)p_last_insert_rowid((sqlite3 *)(intptr_t)handle);
}
