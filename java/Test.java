import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.CompletableFuture;
import java.util.stream.Collectors;

/** Java language test covering modern syntax, generics, records, and concurrency. */
public final class Test {
    private Test() {}

    enum Role {
        ADMIN,
        EDITOR,
        VIEWER
    }

    record User(int id, String name, String email, Role role) {
        User {
            if (name.isBlank() || !email.contains("@")) {
                throw new IllegalArgumentException("invalid user");
            }
        }

        boolean isPrivileged() {
            return role == Role.ADMIN || role == Role.EDITOR;
        }
    }

    sealed interface Result<T> permits Success, Failure {
        static <T> Result<T> success(T value) {
            return new Success<>(value);
        }

        static <T> Result<T> failure(String message) {
            return new Failure<>(message);
        }
    }

    record Success<T>(T value) implements Result<T> {}

    record Failure<T>(String message) implements Result<T> {}

    static Result<User> findUser(List<User> users, int id) {
        return users.stream()
                .filter(user -> user.id() == id)
                .findFirst()
                .<Result<User>>map(Result::success)
                .orElseGet(() -> Result.failure("user " + id + " not found"));
    }

    static String describe(Result<User> result) {
        return switch (result) {
            case Success<User>(User user) -> "%s (%s)".formatted(user.name(), user.role());
            case Failure<User>(String message) -> "error: " + message;
        };
    }

    public static void main(String[] args) {
        List<User> users = List.of(
                new User(1, "Alice", "alice@example.com", Role.ADMIN),
                new User(2, "Bob", "bob@example.com", Role.EDITOR),
                new User(3, "Carol", "carol@example.com", Role.VIEWER));

        Map<Role, List<String>> namesByRole = users.stream()
                .collect(Collectors.groupingBy(User::role,
                        Collectors.mapping(User::name, Collectors.toList())));
        Optional<User> firstViewer = users.stream()
                .filter(user -> user.role() == Role.VIEWER)
                .findFirst();
        CompletableFuture<String> asyncDescription = CompletableFuture
                .supplyAsync(() -> describe(findUser(users, 2)));

        assert users.stream().filter(User::isPrivileged).count() == 2;
        assert firstViewer.map(User::name).orElseThrow().equals("Carol");
        assert namesByRole.get(Role.ADMIN).contains("Alice");
        assert asyncDescription.join().equals("Bob (EDITOR)");
        assert describe(findUser(users, 99)).startsWith("error:");

        System.out.println(namesByRole);
        System.out.println(asyncDescription.join());
    }
}
