$content = @"
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}`

subprojects {
    repositories {
        google()
        mavenCentral()
    }
}

tasks.register("clean", Delete::class) {
    delete(rootProject.buildDir)
}
"@

Set-Content -Path "c:\Users\devel0per\ceres\android\build.gradle.kts" -Value $content -Encoding UTF8