package com.xocami.keepsift

import android.app.Activity
import android.content.Intent
import com.xocami.keepsift.core.action.ActionExecutor
import com.xocami.keepsift.core.db.KeepSiftDatabase

// Debug-only host for ActionExecutor in the instrumented tests (docs/INSTRUMENTED_TEST.md).
class ActionTestActivity : Activity() {
    val actions by lazy { ActionExecutor(this, KeepSiftDatabase.get(applicationContext)) }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (!actions.onActivityResult(requestCode, resultCode)) super.onActivityResult(requestCode, resultCode, data)
    }
}
