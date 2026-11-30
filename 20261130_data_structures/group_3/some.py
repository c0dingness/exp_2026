import dataclasses

my_tuple = (1, 3, 4)
print(my_tuple)

x, y, z = my_tuple

print(x)
print(y)
print(z)


def dodo(x: int) -> tuple[str, int]:
    result = x * 2

    return 'ok', result


def process(settings: tuple[str, str, str]):
    s_a, s_b, s_c = settings


@dataclasses.dataclass
class Settings:
    setting_a: str
    setting_b: str
    setting_c: str


settings_custom = Settings(
    setting_a='true',
    setting_b='ok',
    setting_c='3310'
)


def process_v2(settings: Settings) -> bool:
    if bool(settings.setting_a):
        return True


numbers = [1, 2, 3, 3, 3, 10]
unique_numbers = sorted(list(set(numbers)))
print(unique_numbers)


@dataclasses.dataclass
class User:
    name: str
    home_dir: str


users = [
    User(name='Biba', home_dir='/home/biba'),
    User(name='Labiba', home_dir='/home/labiba'),
    User(name='Boba', home_dir='/home/boba'),
]

users_biba = [x for x in users if x.name == 'Biba']
if len(users_biba) != 1:
    raise ValueError()
else:
    user_biba = users_biba[0]

print(user_biba)

# имя должно быть уникальным
users_d = {x.name: x for x in users}
print(users_d)

print(users_d['Biba'])
