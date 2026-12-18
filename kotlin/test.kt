// Kotlin language test: data classes, sealed types, generics, extensions, and collections.

enum class Role { ADMIN, EDITOR, VIEWER }

data class User(val id: Int, val name: String, val role: Role)

sealed interface Lookup<out T> {
    data class Found<T>(val value: T) : Lookup<T>
    data class Missing(val message: String) : Lookup<Nothing>
}

fun String.titleCase(): String = replaceFirstChar { it.uppercase() }

fun <T> findById(items: List<User>, id: Int, transform: (User) -> T): Lookup<T> =
    items.firstOrNull { it.id == id }?.let { Lookup.Found(transform(it)) }
        ?: Lookup.Missing("user $id not found")

fun describe(result: Lookup<String>): String = when (result) {
    is Lookup.Found -> "Found: ${result.value.titleCase()}"
    is Lookup.Missing -> "Missing: ${result.message}"
}

fun main() {
    val users = listOf(
        User(1, "alice", Role.ADMIN),
        User(2, "bob", Role.EDITOR),
        User(3, "carol", Role.VIEWER),
    )
    val privileged = users.filter { it.role in setOf(Role.ADMIN, Role.EDITOR) }
    val namesByRole = users.groupBy(User::role).mapValues { (_, group) -> group.map(User::name) }
    val found = findById(users, 1, User::name)
    val missing = findById(users, 99, User::name)

    check(privileged.size == 2)
    check(namesByRole[Role.ADMIN] == listOf("alice"))
    check(describe(found) == "Found: Alice")
    check(describe(missing) == "Missing: user 99 not found")
    println(namesByRole)
    println(describe(found))
}
