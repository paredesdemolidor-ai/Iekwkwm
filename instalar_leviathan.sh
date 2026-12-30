#!/bin/bash
set -e
echo '=== Instalando Leviathan OS ==='
cat << 'EOF_LEVIATHAN' > 'settings.gradle.kts'
pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
    }
}
rootProject.name = "LeviathanOS"
include(":app")
EOF_LEVIATHAN
cat << 'EOF_LEVIATHAN' > 'build.gradle.kts'
plugins {
    id("com.android.application") version "8.2.2" apply false
    id("org.jetbrains.kotlin.android") version "1.9.22" apply false
}
EOF_LEVIATHAN
cat << 'EOF_LEVIATHAN' > 'gradle.properties'
org.gradle.jvmargs=-Xmx2048m -Dfile.encoding=UTF-8
android.useAndroidX=true
kotlin.code.style=official
android.nonTransitiveRClass=true
EOF_LEVIATHAN
mkdir -p 'app'
cat << 'EOF_LEVIATHAN' > 'app/build.gradle.kts'
plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

android {
    namespace = "com.leviathan.os"
    compileSdk = 34

    defaultConfig {
        applicationId = "com.leviathan.os"
        minSdk = 26
        targetSdk = 34
        versionCode = 1
        versionName = "1.0.0"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
        }
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = "17"
    }
}

dependencies {
    implementation("androidx.core:core-ktx:1.12.0")
    implementation("androidx.appcompat:appcompat:1.6.1")
    implementation("com.google.android.material:material:1.11.0")
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.7.3")
}
EOF_LEVIATHAN
mkdir -p 'app/src/main/res/values'
cat << 'EOF_LEVIATHAN' > 'app/src/main/res/values/strings.xml'
<resources>
    <string name="app_name">Leviathan OS</string>
</resources>
EOF_LEVIATHAN
mkdir -p 'app/src/main/res/xml'
cat << 'EOF_LEVIATHAN' > 'app/src/main/res/xml/accessibility_service_config.xml'
<?xml version="1.0" encoding="utf-8"?>
<accessibility-service xmlns:android="http://schemas.android.com/apk/res/android"
    android:accessibilityEventTypes="typeWindowStateChanged"
    android:accessibilityFeedbackType="feedbackGeneric"
    android:canPerformGestures="true"
    android:canRetrieveWindowContent="false"
    android:description="@string/app_name"
    android:notificationTimeout="100" />
EOF_LEVIATHAN
mkdir -p 'app/src/main'
cat << 'EOF_LEVIATHAN' > 'app/src/main/AndroidManifest.xml'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">

    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
    <uses-permission android:name="android.permission.SYSTEM_ALERT_WINDOW" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_DATA_SYNC" />
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />

    <application
        android:allowBackup="true"
        android:label="@string/app_name"
        android:theme="@style/Theme.MaterialComponents.DayNight.NoActionBar">

        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:screenOrientation="portrait">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>

        <service
            android:name=".FloatingPanelService"
            android:enabled="true"
            android:exported="false"
            android:foregroundServiceType="dataSync" />

        <service
            android:name=".FischAccessibilityService"
            android:permission="android.permission.BIND_ACCESSIBILITY_SERVICE"
            android:exported="true">
            <intent-filter>
                <action android:name="android.accessibilityservice.AccessibilityService" />
            </intent-filter>
            <meta-data
                android:name="android.accessibilityservice"
                android:resource="@xml/accessibility_service_config" />
        </service>
    </application>
</manifest>
EOF_LEVIATHAN
mkdir -p 'app/src/main/assets/data'
cat << 'EOF_LEVIATHAN' > 'app/src/main/assets/data/rods.json'
{
  "rods": [
    {
      "id": "lullaby",
      "name": "Lullaby",
      "category": ["buffs", "money", "boss_hunt"],
      "lureSpeed": 65,
      "luck": 125,
      "control": 0.20,
      "resilience": 25,
      "maxKg": 25000,
      "passive": "10% Peppermint, perfura o peixe ao puxar, +25% Sorte e alternancia de modos.",
      "bestEnchants": ["Herculean", "Mystical", "Steady", "Clever"],
      "skins": ["Padrao", "Prismatic Lullaby"],
      "history": "Lancamento: Status altos | Atual: Control 0.20 e 25,000kg base."
    },
    {
      "id": "trident_rod",
      "name": "Trident Rod",
      "category": ["money", "afk"],
      "lureSpeed": 20,
      "luck": 150,
      "control": 0.0,
      "resilience": 0,
      "maxKg": 6000,
      "passive": "30% mutacao Atlantean (3x) e atordoa o peixe.",
      "bestEnchants": ["Hasty", "Quality", "Clever"],
      "skins": ["Padrao"],
      "history": "Excelente para farm de dinheiro AFK com Hasty."
    },
    {
      "id": "rod_of_the_depths",
      "name": "Rod Of The Depths",
      "category": ["xp", "money", "afk"],
      "lureSpeed": 65,
      "luck": 130,
      "control": 0.15,
      "resilience": 10,
      "maxKg": 30000,
      "passive": "Invoca um fantasma a cada 3 pescas que entrega um peixe extra.",
      "bestEnchants": ["Clever", "Abyssal", "Wormhole"],
      "skins": ["Padrao"],
      "history": "Top tier para XP com Clever."
    },
    {
      "id": "apollos_sunshot",
      "name": "Apollo's Sunshot",
      "category": ["boss_hunt", "money", "limited"],
      "lureSpeed": 75,
      "luck": 180,
      "control": 0.18,
      "resilience": 30,
      "maxKg": 100000,
      "passive": "Vara de Zeus no Olimpo com bonus solar e alta resistencia a chefes.",
      "bestEnchants": ["Mystical", "Resilient", "Herculean"],
      "skins": ["Padrao"],
      "history": "Obtida na area de Zeus no Olimpo."
    }
  ]
}
EOF_LEVIATHAN
mkdir -p 'app/src/main/assets/data'
cat << 'EOF_LEVIATHAN' > 'app/src/main/assets/data/enchants.json'
{
  "enchants": [
    { "name": "Herculean", "relic": "Enchant Relic", "bonus": "+25,000kg, +0.2 Control, +10% Progress", "use": "Bosses e varas dificeis" },
    { "name": "Hasty", "relic": "Enchant Relic", "bonus": "+55% Lure Speed", "use": "AFK Farm rapido" },
    { "name": "Clever", "relic": "Enchant Relic", "bonus": "2.25x XP", "use": "Farm de Nivel" },
    { "name": "Abyssal", "relic": "Enchant Relic", "bonus": "10% Abyssal (3.5x valor)", "use": "Farm de C$" },
    { "name": "Mystical", "relic": "Exalted Relic", "bonus": "+45% Resilience, +25% Luck, +15% Lure, +10% Progress", "use": "Boss Hunt e Miticos" },
    { "name": "Sovereign", "relic": "Exalted / Especial", "bonus": "Alto poder e mutacao quando carregado com reliquias", "use": "Endgame" }
  ]
}
EOF_LEVIATHAN
mkdir -p 'app/src/main/assets/data'
cat << 'EOF_LEVIATHAN' > 'app/src/main/assets/data/bestiary_guides.json'
{
  "guides": [
    {
      "title": "Maestria Lullaby (Buffs por 3 Minutos)",
      "steps": [
        "1. Equipe Lullaby + isca Squid (11,996x) ou Instant Catcher.",
        "2. Ative 'Monitor Maestria Lullaby' no painel flutuante.",
        "3. O bot oculta o HUD pela camera no topo direito e alterna o modo da vara automaticamente.",
        "4. Mantem todos os buffs ativos simultaneamente."
      ]
    },
    {
      "title": "Olimpo & Atlantida (Boss + Minigame)",
      "steps": [
        "1. Ative 'Modo Boss / Evasao' no painel.",
        "2. Durante a luta, o bot alterna toques curtos para evitar perder progresso nos ataques.",
        "3. No minigame pos-boss, desvie dos projeteis."
      ]
    },
    {
      "title": "Apollo's Sunshot (Area de Zeus - Olimpo)",
      "steps": [
        "1. Use o Planador de Elite ate o templo de Zeus.",
        "2. Use o Totem solar se o clima nao estiver ativo.",
        "3. Complete os requisitos do NPC e equipe Mystical/Herculean."
      ]
    },
    {
      "title": "Pets, Acessorios e Itens (Glider / Bobber)",
      "steps": [
        "• Planador de Elite (Slot 4): Essencial para alcancar ilhas altas no Olimpo.",
        "• Bobina de Velocidade (Slot 6): Aumenta estabilidade na puxada.",
        "• Globo de Neve Magico (Slot 8): Ativa eventos/clima invernal."
      ]
    }
  ]
}
EOF_LEVIATHAN
mkdir -p 'app/src/main/java/com/leviathan/os'
cat << 'EOF_LEVIATHAN' > 'app/src/main/java/com/leviathan/os/LullabyMoonView.kt'
package com.leviathan.os

import android.animation.ValueAnimator
import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RadialGradient
import android.graphics.Shader
import android.util.AttributeSet
import android.view.View
import android.view.animation.LinearInterpolator
import kotlin.math.cos
import kotlin.math.sin
import kotlin.random.Random

class LullabyMoonView @JvmOverloads constructor(
    context: Context,
    attrs: AttributeSet? = null
) : View(context, attrs) {

    private val bgPaint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val moonPaint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val glowPaint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val particlePaint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val silhouettePaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        color = Color.parseColor("#0A0614")
    }

    private var phase = 0f
    private val particles = List(45) {
        Triple(Random.nextFloat(), Random.nextFloat(), Random.nextFloat() * 4f + 1.5f)
    }

    private val animator = ValueAnimator.ofFloat(0f, (Math.PI * 2).toFloat()).apply {
        duration = 8000L
        repeatCount = ValueAnimator.INFINITE
        interpolator = LinearInterpolator()
        addUpdateListener {
            phase = it.animatedValue as Float
            invalidate()
        }
    }

    override fun onAttachedToWindow() {
        super.onAttachedToWindow()
        animator.start()
    }

    override fun onDetachedFromWindow() {
        animator.cancel()
        super.onDetachedFromWindow()
    }

    override fun onDraw(canvas: Canvas) {
        super.onDraw(canvas)
        val w = width.toFloat()
        val h = height.toFloat()
        if (w <= 0f || h <= 0f) return

        bgPaint.shader = LinearGradient(
            0f, 0f, 0f, h,
            intArrayOf(
                Color.parseColor("#090418"),
                Color.parseColor("#1A0B3B"),
                Color.parseColor("#2B124C")
            ),
            null,
            Shader.TileMode.CLAMP
        )
        canvas.drawRect(0f, 0f, w, h, bgPaint)

        val moonX = w * 0.72f + sin(phase) * 12f
        val moonY = h * 0.22f + cos(phase) * 8f
        val moonR = w * 0.17f

        glowPaint.shader = RadialGradient(
            moonX, moonY, moonR * 2.4f,
            intArrayOf(Color.parseColor("#66D8B4FF"), Color.TRANSPARENT),
            null,
            Shader.TileMode.CLAMP
        )
        canvas.drawCircle(moonX, moonY, moonR * 2.4f, glowPaint)

        moonPaint.shader = RadialGradient(
            moonX - moonR * 0.2f, moonY - moonR * 0.2f, moonR * 1.2f,
            intArrayOf(Color.parseColor("#FFF8FF"), Color.parseColor("#C792EA")),
            null,
            Shader.TileMode.CLAMP
        )
        canvas.drawCircle(moonX, moonY, moonR, moonPaint)

        particles.forEachIndexed { idx, (px, py, radius) ->
            val drawX = (px * w + sin(phase + idx) * 18f) % w
            val drawY = ((py * h - phase * 25f) % h + h) % h
            particlePaint.color = if (idx % 3 == 0) Color.parseColor("#80FFEA") else Color.parseColor("#E0AAFF")
            particlePaint.alpha = (130 + 100 * sin(phase + idx)).toInt().coerceIn(40, 240)
            canvas.drawCircle(drawX, drawY, radius, particlePaint)
        }

        val pierY = h * 0.62f
        canvas.drawRect(0f, pierY, w * 0.58f, pierY + 26f, silhouettePaint)
        canvas.drawRect(w * 0.15f, pierY + 26f, w * 0.19f, h, silhouettePaint)
        canvas.drawRect(w * 0.45f, pierY + 26f, w * 0.49f, h, silhouettePaint)

        val charX = w * 0.50f
        canvas.drawCircle(charX, pierY - 38f, 16f, silhouettePaint)
        canvas.drawRoundRect(charX - 16f, pierY - 22f, charX + 16f, pierY + 4f, 10f, 10f, silhouettePaint)

        val legSwing = sin(phase * 2f) * 8f
        val legPaint = Paint(silhouettePaint).apply {
            strokeWidth = 9f
            strokeCap = Paint.Cap.ROUND
        }
        canvas.drawLine(charX + 10f, pierY + 2f, charX + 18f + legSwing, pierY + 34f, legPaint)

        val rodPaint = Paint().apply {
            color = Color.parseColor("#D8B4FF")
            strokeWidth = 4f
            style = Paint.Style.STROKE
            isAntiAlias = true
        }
        val rodPath = Path().apply {
            moveTo(charX + 8f, pierY - 14f)
            quadTo(w * 0.62f, pierY - 95f, w * 0.72f, pierY - 125f)
        }
        canvas.drawPath(rodPath, rodPaint)
    }
}
EOF_LEVIATHAN
mkdir -p 'app/src/main/java/com/leviathan/os'
cat << 'EOF_LEVIATHAN' > 'app/src/main/java/com/leviathan/os/SystemDiagnostics.kt'
package com.leviathan.os

import android.app.ActivityManager
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager
import android.os.Build
import android.os.Environment
import android.os.StatFs
import java.io.File
import java.net.InetSocketAddress
import java.net.Socket
import java.util.Locale

object SystemDiagnostics {

    data class DeviceReport(
        val model: String,
        val androidVersion: String,
        val screenRes: String,
        val ramUsedMb: Long,
        val ramTotalMb: Long,
        val storageFreeGb: String,
        val storageTotalGb: String,
        val cpuTempCelsius: Float
    )

    fun inspectDevice(context: Context): DeviceReport {
        val am = context.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
        val memInfo = ActivityManager.MemoryInfo()
        am.getMemoryInfo(memInfo)

        val totalRam = memInfo.totalMem / (1024 * 1024)
        val availRam = memInfo.availMem / (1024 * 1024)
        val usedRam = totalRam - availRam

        val stat = StatFs(Environment.getDataDirectory().path)
        val totalStorage = (stat.blockCountLong * stat.blockSizeLong) / (1024.0 * 1024.0 * 1024.0)
        val freeStorage = (stat.availableBlocksLong * stat.blockSizeLong) / (1024.0 * 1024.0 * 1024.0)

        val metrics = context.resources.displayMetrics
        val screen = "${metrics.widthPixels}x${metrics.heightPixels} (${metrics.densityDpi}dpi)"

        val temp = readCpuOrBatteryTemp(context)

        return DeviceReport(
            model = "${Build.MANUFACTURER.uppercase(Locale.US)} ${Build.MODEL}",
            androidVersion = "Android ${Build.VERSION.RELEASE} (SDK ${Build.VERSION.SDK_INT})",
            screenRes = screen,
            ramUsedMb = usedRam,
            ramTotalMb = totalRam,
            storageFreeGb = String.format(Locale.US, "%.1f", freeStorage),
            storageTotalGb = String.format(Locale.US, "%.1f", totalStorage),
            cpuTempCelsius = temp
        )
    }

    private fun readCpuOrBatteryTemp(context: Context): Float {
        try {
            for (i in 0..10) {
                val f = File("/sys/class/thermal/thermal_zone$i/temp")
                if (f.exists() && f.canRead()) {
                    val raw = f.readText().trim().toFloatOrNull() ?: continue
                    val celsius = if (raw > 1000f) raw / 1000f else raw
                    if (celsius in 20f..110f) return celsius
                }
            }
        } catch (_: Exception) {
        }

        val intent = context.registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
        val battTemp = intent?.getIntExtra(BatteryManager.EXTRA_TEMPERATURE, 0) ?: 0
        return if (battTemp > 0) battTemp / 10f else 35.0f
    }

    fun testDnsPing(host: String, port: Int = 53): Long {
        return try {
            val start = System.currentTimeMillis()
            Socket().use { socket ->
                socket.connect(InetSocketAddress(host, port), 1500)
            }
            System.currentTimeMillis() - start
        } catch (_: Exception) {
            -1L
        }
    }
}
EOF_LEVIATHAN
mkdir -p 'app/src/main/java/com/leviathan/os'
cat << 'EOF_LEVIATHAN' > 'app/src/main/java/com/leviathan/os/FischAccessibilityService.kt'
package com.leviathan.os

import android.accessibilityservice.AccessibilityService
import android.accessibilityservice.GestureDescription
import android.graphics.Path
import android.view.accessibility.AccessibilityEvent
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.delay
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch

class FischAccessibilityService : AccessibilityService() {

    companion object {
        var instance: FischAccessibilityService? = null
        var isFarming = false
        var selectedRodId = "lullaby"
        var perfectCatchEnabled = true
        var bossEvasionEnabled = true
        var lullabyBuffMonitor = true
        var skipMinigameMode = false
    }

    private val serviceScope = CoroutineScope(Dispatchers.Default + SupervisorJob())
    private var farmJob: Job? = null

    override fun onServiceConnected() {
        super.onServiceConnected()
        instance = this
    }

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {}

    override fun onInterrupt() {
        stopFarming()
    }

    override fun onDestroy() {
        stopFarming()
        instance = null
        serviceScope.cancel()
        super.onDestroy()
    }

    fun startFarming(screenWidth: Int, screenHeight: Int) {
        if (isFarming) return
        isFarming = true

        farmJob = serviceScope.launch {
            hideRobloxHudSafe(screenWidth, screenHeight)
            delay(500)

            var cycleCount = 0
            while (isActive && isFarming) {
                cycleCount++

                // Arremesso seguro no centro
                performTap(screenWidth * 0.50f, screenHeight * 0.45f, 320L)
                delay(1200)

                // Agitar (Shake) apenas na zona segura central
                repeat(12) { idx ->
                    if (!isFarming) return@repeat
                    val safeX = screenWidth * (0.35f + (idx % 3) * 0.15f)
                    val safeY = screenHeight * (0.42f + (idx % 2) * 0.12f)
                    performTap(safeX, safeY, 45L)
                    delay(280)
                }

                // Minigame: Perfect Catch / Boss Evasion
                val reelDuration = if (skipMinigameMode) 900L else 3200L
                val startReel = System.currentTimeMillis()
                while (System.currentTimeMillis() - startReel < reelDuration && isFarming) {
                    val holdTime = when {
                        perfectCatchEnabled -> 140L
                        bossEvasionEnabled -> 95L
                        else -> 120L
                    }
                    performTap(screenWidth * 0.50f, screenHeight * 0.65f, holdTime)
                    delay(110)
                }

                delay(900)

                // Se Maestria Lullaby estiver ativa, alterna modo nas setas giratorias a cada 3 ciclos
                if (lullabyBuffMonitor && selectedRodId == "lullaby" && cycleCount % 3 == 0) {
                    performTap(screenWidth * 0.77f, screenHeight * 0.62f, 50L)
                    delay(250)
                }

                hideRobloxHudSafe(screenWidth, screenHeight)
                delay(400)
            }
        }
    }

    fun stopFarming() {
        isFarming = false
        farmJob?.cancel()
        farmJob = null
    }

    private suspend fun hideRobloxHudSafe(w: Int, h: Int) {
        performTap(w * 0.87f, h * 0.08f, 50L)
        delay(220)
        performTap(w * 0.81f, h * 0.08f, 50L)
    }

    fun performTap(x: Float, y: Float, durationMs: Long = 50L) {
        val path = Path().apply { moveTo(x, y) }
        val gesture = GestureDescription.Builder()
            .addStroke(GestureDescription.StrokeDescription(path, 0, durationMs))
            .build()
        dispatchGesture(gesture, null, null)
    }
}
EOF_LEVIATHAN
mkdir -p 'app/src/main/java/com/leviathan/os'
cat << 'EOF_LEVIATHAN' > 'app/src/main/java/com/leviathan/os/FloatingPanelService.kt'
package com.leviathan.os

import android.animation.ObjectAnimator
import android.annotation.SuppressLint
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Intent
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.IBinder
import android.view.Gravity
import android.view.MotionEvent
import android.view.View
import android.view.WindowManager
import android.view.animation.OvershootInterpolator
import android.widget.Button
import android.widget.EditText
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.Switch
import android.widget.TextView
import android.widget.Toast
import androidx.core.app.NotificationCompat
import org.json.JSONObject
import kotlin.math.abs

class FloatingPanelService : Service() {

    private lateinit var windowManager: WindowManager
    private var rootContainer: FrameLayout? = null
    private var bubbleView: TextView? = null
    private var panelView: LinearLayout? = null
    private var isExpanded = false

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        startForegroundNotification()
        windowManager = getSystemService(WINDOW_SERVICE) as WindowManager
        createFloatingUi()
    }

    private fun startForegroundNotification() {
        val channelId = "leviathan_overlay"
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                channelId,
                "Leviathan OS Overlay",
                NotificationManager.IMPORTANCE_LOW
            )
            getSystemService(NotificationManager::class.java).createNotificationChannel(channel)
        }
        val notification = NotificationCompat.Builder(this, channelId)
            .setContentTitle("Leviathan OS Ativo")
            .setContentText("Toque na lua flutuante para abrir o painel")
            .setSmallIcon(android.R.drawable.ic_menu_compass)
            .build()
        startForeground(101, notification)
    }

    private fun createFloatingUi() {
        val layoutFlag = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
        } else {
            @Suppress("DEPRECATION")
            WindowManager.LayoutParams.TYPE_PHONE
        }

        val params = WindowManager.LayoutParams(
            WindowManager.LayoutParams.WRAP_CONTENT,
            WindowManager.LayoutParams.WRAP_CONTENT,
            layoutFlag,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            x = 40
            y = 220
        }

        rootContainer = FrameLayout(this)

        bubbleView = TextView(this).apply {
            setText("🌙")
            textSize = 24f
            gravity = Gravity.CENTER
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.parseColor("#E61C0E36"))
                setStroke(4, Color.parseColor("#C792EA"))
            }
            setPadding(28, 28, 28, 28)
        }

        panelView = buildPanelLayout()
        panelView?.visibility = View.GONE

        rootContainer?.addView(bubbleView)
        rootContainer?.addView(panelView)

        setupDragAndClick(bubbleView!!, params)
        windowManager.addView(rootContainer, params)
    }

    @SuppressLint("ClickableViewAccessibility")
    private fun setupDragAndClick(target: View, params: WindowManager.LayoutParams) {
        var initialX = 0
        var initialY = 0
        var initialTouchX = 0f
        var initialTouchY = 0f

        target.setOnTouchListener { _, event ->
            when (event.action) {
                MotionEvent.ACTION_DOWN -> {
                    initialX = params.x
                    initialY = params.y
                    initialTouchX = event.rawX
                    initialTouchY = event.rawY
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    params.x = initialX + (event.rawX - initialTouchX).toInt()
                    params.y = initialY + (event.rawY - initialTouchY).toInt()
                    windowManager.updateViewLayout(rootContainer, params)
                    true
                }
                MotionEvent.ACTION_UP -> {
                    val dx = abs(event.rawX - initialTouchX)
                    val dy = abs(event.rawY - initialTouchY)
                    if (dx < 12 && dy < 12) {
                        togglePanelAnimation()
                    }
                    true
                }
                else -> false
            }
        }
    }

    private fun togglePanelAnimation() {
        isExpanded = !isExpanded
        if (isExpanded) {
            ObjectAnimator.ofFloat(bubbleView, "rotation", 0f, 360f).apply {
                duration = 320
                start()
            }
            bubbleView?.visibility = View.GONE
            panelView?.visibility = View.VISIBLE
            panelView?.scaleX = 0.7f
            panelView?.scaleY = 0.7f
            panelView?.animate()
                ?.scaleX(1f)
                ?.scaleY(1f)
                ?.setDuration(260)
                ?.setInterpolator(OvershootInterpolator())
                ?.start()
        } else {
            panelView?.visibility = View.GONE
            bubbleView?.visibility = View.VISIBLE
        }
    }

    private fun buildPanelLayout(): LinearLayout {
        val container = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            background = GradientDrawable().apply {
                cornerRadius = 36f
                setColor(Color.parseColor("#EB120826"))
                setStroke(3, Color.parseColor("#9D4EDD"))
            }
            setPadding(24, 20, 24, 20)
        }

        val header = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        val title = TextView(this).apply {
            setText("LEVIATHAN OS • FISCH")
            setTextColor(Color.parseColor("#E0AAFF"))
            textSize = 14f
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
        }
        val btnMin = Button(this).apply {
            setText("—")
            setOnClickListener { togglePanelAnimation() }
        }
        val btnClose = Button(this).apply {
            setText("✕")
            setOnClickListener {
                FischAccessibilityService.instance?.stopFarming()
                stopSelf()
            }
        }
        header.addView(title)
        header.addView(btnMin)
        header.addView(btnClose)
        container.addView(header)

        val scrollContent = ScrollView(this).apply {
            layoutParams = LinearLayout.LayoutParams(680, 560)
        }
        val contentBox = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(0, 12, 0, 12)
        }
        scrollContent.addView(contentBox)

        val tabBar = LinearLayout(this).apply { orientation = LinearLayout.HORIZONTAL }
        val tabs = listOf("Farm", "Varas", "Enchants", "Guias", "Extra")
        tabs.forEach { tabName ->
            val tabBtn = Button(this).apply {
                setText(tabName)
                textSize = 10f
                setOnClickListener { renderTabContent(tabName, contentBox) }
            }
            tabBar.addView(tabBtn)
        }
        container.addView(tabBar)
        container.addView(scrollContent)

        renderTabContent("Farm", contentBox)
        return container
    }

    private fun renderTabContent(tab: String, box: LinearLayout) {
        box.removeAllViews()
        val metrics = resources.displayMetrics

        when (tab) {
            "Farm" -> {
                val statusTxt = TextView(this).apply {
                    setText(if (FischAccessibilityService.isFarming) "Status: FARMANDO AFK" else "Status: Parado")
                    setTextColor(Color.WHITE)
                }
                val btnToggleFarm = Button(this).apply {
                    setText(if (FischAccessibilityService.isFarming) "PARAR AUTO-FARM" else "INICIAR AUTO-FARM")
                    setOnClickListener {
                        val svc = FischAccessibilityService.instance
                        if (svc == null) {
                            Toast.makeText(context, "Ative a Acessibilidade primeiro!", Toast.LENGTH_SHORT).show()
                        } else if (FischAccessibilityService.isFarming) {
                            svc.stopFarming()
                            setText("INICIAR AUTO-FARM")
                            statusTxt.setText("Status: Parado")
                        } else {
                            svc.startFarming(metrics.widthPixels, metrics.heightPixels)
                            setText("PARAR AUTO-FARM")
                            statusTxt.setText("Status: FARMANDO AFK")
                        }
                    }
                }
                val swPerfect = Switch(this).apply {
                    setText("Perfect Catch")
                    setTextColor(Color.WHITE)
                    isChecked = FischAccessibilityService.perfectCatchEnabled
                    setOnCheckedChangeListener { _, isChecked ->
                        FischAccessibilityService.perfectCatchEnabled = isChecked
                    }
                }
                val swBoss = Switch(this).apply {
                    setText("Modo Boss / Evasao Ataques")
                    setTextColor(Color.WHITE)
                    isChecked = FischAccessibilityService.bossEvasionEnabled
                    setOnCheckedChangeListener { _, isChecked ->
                        FischAccessibilityService.bossEvasionEnabled = isChecked
                    }
                }
                val swLullaby = Switch(this).apply {
                    setText("Monitor Maestria Lullaby (3m)")
                    setTextColor(Color.WHITE)
                    isChecked = FischAccessibilityService.lullabyBuffMonitor
                    setOnCheckedChangeListener { _, isChecked ->
                        FischAccessibilityService.lullabyBuffMonitor = isChecked
                    }
                }
                val swSkip = Switch(this).apply {
                    setText("Modo Rapido (Ignorar Minigame Longo)")
                    setTextColor(Color.WHITE)
                    isChecked = FischAccessibilityService.skipMinigameMode
                    setOnCheckedChangeListener { _, isChecked ->
                        FischAccessibilityService.skipMinigameMode = isChecked
                    }
                }
                box.addView(statusTxt)
                box.addView(btnToggleFarm)
                box.addView(swPerfect)
                box.addView(swBoss)
                box.addView(swLullaby)
                box.addView(swSkip)
            }
            "Varas" -> {
                val jsonStr = assets.open("data/rods.json").bufferedReader().use { it.readText() }
                val rods = JSONObject(jsonStr).getJSONArray("rods")
                for (i in 0 until rods.length()) {
                    val r = rods.getJSONObject(i)
                    val rodId = r.getString("id")
                    val rodName = r.getString("name")
                    val tv = TextView(this).apply {
                        setText(
                            "• $rodName | Lure: ${r.getInt("lureSpeed")}% | Luck: ${r.getInt("luck")}% | Control: ${r.getDouble("control")}
" +
                            "  Passiva: ${r.getString("passive")}
" +
                            "  Historico: ${r.getString("history")}
" +
                            "  Melhores Enchants: ${r.getJSONArray("bestEnchants")}"
                        )
                        setTextColor(Color.parseColor("#E0AAFF"))
                        textSize = 11f
                        setPadding(0, 8, 0, 4)
                    }
                    val btnSelect = Button(this).apply {
                        setText(if (FischAccessibilityService.selectedRodId == rodId) "✓ Equipada ($rodName)" else "Selecionar $rodName")
                        textSize = 11f
                        setOnClickListener {
                            FischAccessibilityService.selectedRodId = rodId
                            renderTabContent("Varas", box)
                        }
                    }
                    box.addView(tv)
                    box.addView(btnSelect)
                }
            }
            "Enchants" -> {
                val jsonStr = assets.open("data/enchants.json").bufferedReader().use { it.readText() }
                val enchants = JSONObject(jsonStr).getJSONArray("enchants")
                for (i in 0 until enchants.length()) {
                    val e = enchants.getJSONObject(i)
                    val tv = TextView(this).apply {
                        setText(
                            "✦ ${e.getString("name")} (${e.getString("relic")})
" +
                            "  Efeito: ${e.getString("bonus")}
" +
                            "  Indicado para: ${e.getString("use")}"
                        )
                        setTextColor(Color.WHITE)
                        textSize = 11f
                        setPadding(0, 8, 0, 8)
                    }
                    box.addView(tv)
                }
            }
            "Guias" -> {
                val jsonStr = assets.open("data/bestiary_guides.json").bufferedReader().use { it.readText() }
                val guides = JSONObject(jsonStr).getJSONArray("guides")
                for (i in 0 until guides.length()) {
                    val g = guides.getJSONObject(i)
                    val stepsArr = g.getJSONArray("steps")
                    val sb = StringBuilder("📌 ${g.getString("title")}
")
                    for (j in 0 until stepsArr.length()) {
                        sb.append(stepsArr.getString(j)).append("
")
                    }
                    val tv = TextView(this).apply {
                        setText(sb.toString().trim())
                        setTextColor(Color.WHITE)
                        textSize = 11f
                        setPadding(0, 8, 0, 8)
                    }
                    box.addView(tv)
                }
            }
            "Extra" -> {
                val info = TextView(this).apply {
                    setText("Multitarefa: Use a Tela Dividida / Janela Pop-up do Android para assistir YouTube ou Tomato por cima sem pausar o auto-click.")
                    setTextColor(Color.LTGRAY)
                    textSize = 12f
                }
                val btnSplit = Button(this).apply {
                    setText("Abrir YouTube em Janela Dividida")
                    setOnClickListener {
                        val intent = packageManager.getLaunchIntentForPackage("com.google.android.youtube")
                        if (intent != null) {
                            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_LAUNCH_ADJACENT)
                            startActivity(intent)
                        } else {
                            Toast.makeText(context, "Abra o YouTube/Tomato pelo menu Recentes em Janela Pop-up", Toast.LENGTH_LONG).show()
                        }
                    }
                }
                box.addView(info)
                box.addView(btnSplit)
            }
        }
    }

    override fun onDestroy() {
        rootContainer?.let { windowManager.removeView(it) }
        super.onDestroy()
    }
}
EOF_LEVIATHAN
mkdir -p 'app/src/main/java/com/leviathan/os'
cat << 'EOF_LEVIATHAN' > 'app/src/main/java/com/leviathan/os/MainActivity.kt'
package com.leviathan.os

import android.content.Intent
import android.graphics.Color
import android.graphics.drawable.GradientDrawable
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.view.Gravity
import android.widget.Button
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

class MainActivity : AppCompatActivity() {

    private val uiScope = CoroutineScope(Dispatchers.Main + SupervisorJob())

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val root = FrameLayout(this)
        val moonBg = LullabyMoonView(this)
        root.addView(moonBg)

        val scroll = ScrollView(this)
        val content = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(48, 80, 48, 80)
        }

        val title = TextView(this).apply {
            setText("LEVIATHAN OS")
            textSize = 30f
            setTextColor(Color.WHITE)
            gravity = Gravity.CENTER
        }
        val subtitle = TextView(this).apply {
            setText("Fisch Assistant & Auto-Farm Engine")
            textSize = 14f
            setTextColor(Color.parseColor("#E0AAFF"))
            gravity = Gravity.CENTER
            setPadding(0, 8, 0, 48)
        }

        val btnOverlay = createGlassButton("1. Permitir Sobreposicao (Bolinha)") {
            if (!Settings.canDrawOverlays(this)) {
                val intent = Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION, Uri.parse("package:$packageName"))
                startActivity(intent)
            } else {
                Toast.makeText(this, "Sobreposicao ja permitida!", Toast.LENGTH_SHORT).show()
            }
        }

        val btnAccessibility = createGlassButton("2. Ativar Acessibilidade (Auto-Click)") {
            startActivity(Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS))
        }

        val btnStartBubble = createGlassButton("3. INICIAR BOLINHA FLUTUANTE") {
            if (!Settings.canDrawOverlays(this)) {
                Toast.makeText(this, "Conceda a permissao de sobreposicao primeiro!", Toast.LENGTH_SHORT).show()
                return@createGlassButton
            }
            val svcIntent = Intent(this, FloatingPanelService::class.java)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                startForegroundService(svcIntent)
            } else {
                startService(svcIntent)
            }
            Toast.makeText(this, "Bolinha ativada! Abra o Roblox.", Toast.LENGTH_SHORT).show()
        }

        val diagBox = TextView(this).apply {
            setTextColor(Color.WHITE)
            textSize = 13f
            setPadding(32, 32, 32, 32)
            background = GradientDrawable().apply {
                cornerRadius = 28f
                setColor(Color.parseColor("#880D0620"))
                setStroke(2, Color.parseColor("#7B2CBF"))
            }
        }

        val report = SystemDiagnostics.inspectDevice(this)
        val initialText = """
            VISTORIA DO SISTEMA
            • Aparelho: ${report.model}
            • Sistema: ${report.androidVersion}
            • Tela: ${report.screenRes}
            • RAM: ${report.ramUsedMb}MB / ${report.ramTotalMb}MB
            • Armazenamento Livre: ${report.storageFreeGb}GB / ${report.storageTotalGb}GB
            • Temperatura: ${report.cpuTempCelsius}°C
            • Ping DNS: Testando...
        """.trimIndent()
        diagBox.setText(initialText)

        uiScope.launch(Dispatchers.IO) {
            val cfPing = SystemDiagnostics.testDnsPing("1.1.1.1")
            val ggPing = SystemDiagnostics.testDnsPing("8.8.8.8")
            withContext(Dispatchers.Main) {
                diagBox.setText(
                    initialText.replace(
                        "• Ping DNS: Testando...",
                        "• Ping Cloudflare (1.1.1.1): ${cfPing}ms | Google (8.8.8.8): ${ggPing}ms"
                    )
                )
            }
        }

        content.addView(title)
        content.addView(subtitle)
        content.addView(btnOverlay)
        content.addView(btnAccessibility)
        content.addView(btnStartBubble)
        content.addView(diagBox)

        scroll.addView(content)
        root.addView(scroll)
        setContentView(root)
    }

    private fun createGlassButton(label: String, onClick: () -> Unit): Button {
        return Button(this).apply {
            setText(label)
            setTextColor(Color.WHITE)
            background = GradientDrawable().apply {
                cornerRadius = 32f
                setColor(Color.parseColor("#99240046"))
                setStroke(3, Color.parseColor("#C77DFF"))
            }
            val lp = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { setMargins(0, 0, 0, 24) }
            layoutParams = lp
            setOnClickListener { onClick() }
        }
    }

    override fun onDestroy() {
        uiScope.cancel()
        super.onDestroy()
    }
}
EOF_LEVIATHAN
echo '=== Arquivos extraidos com sucesso! ==='
