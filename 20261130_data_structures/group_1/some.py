import dataclasses
from xxlimited_35 import error

some_tuple = (1, 3, 5)

x, y, z = some_tuple

print(x)
print(y)
print(z)


def process(x: int) -> tuple[str, int]:
    if x < 0:
        error = 'xxx'
    else:
        error = 'no error'

    result = x + 10
    return error, result


my_list = [
    (1, 'koko'),
    (2, 'nono'),
]

s = [f'{number}:{value}' for number, value in my_list]


def process_v2(settings: tuple[str, str]):
    setting_a, setting_b = settings

    return


@dataclasses.dataclass
class Settings:
    setting_x: str
    setting_b: str


def process_v2(settings: Settings):
    settings.setting_x

    settings.setting_b

    return


numbers = [1, 3, 3, 1, 7, 9, 5]
unique_numbers = set(numbers)
print(unique_numbers)

example = [x for x in set(numbers) if x > 5]
print(example)


example = [x for x in set(numbers) if x == 5]


@dataclasses.dataclass
class User:
    id: int
    name: str
    home_dir: str

user_biba = User(id=555, name='Biba', home_dir='/home/biba')

users = {
    user_biba.id: user_biba,
    666: User(id=666, name='Boba', home_dir='/home/boba')
}

u = users.get(555)
print(u)






















