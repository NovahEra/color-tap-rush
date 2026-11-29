#!/usr/bin/env bash
G=app/build.gradle
grep -q "kotlin-stdlib-jdk7:1.8.22" "$G" || cat >> "$G" <<'GRADLE'

dependencies {
    constraints {
        implementation("org.jetbrains.kotlin:kotlin-stdlib-jdk7:1.8.22")
        implementation("org.jetbrains.kotlin:kotlin-stdlib-jdk8:1.8.22")
    }
}
GRADLE
echo "kotlin constraint applied"
