// Kotlin script test: typed variables, functions, lambdas, ranges, and null safety.

data class Check(val name: String, val passed: Boolean)

fun classify(value: Int): String = when {
    value < 0 -> "negative"
    value == 0 -> "zero"
    value % 2 == 0 -> "even"
    else -> "odd"
}

val checks = (1..5).map { value ->
    Check("$value is odd", classify(value) == if (value % 2 == 0) "even" else "odd")
}
val successful = checks.filter(Check::passed)
val optional: String? = successful.firstOrNull()?.name

check(successful.size == 5)
check(optional?.contains("1") == true)
println(successful.joinToString { it.name })
