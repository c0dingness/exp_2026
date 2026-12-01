import dataclasses
import random

my_tuple = (1, 3, 7)

print(my_tuple)

# Распаковка
x, y, z = my_tuple

print(x)
print(y)
print(z)

result = (x, y, z)


def process(x: int) -> tuple[str, int]:
    if x < 0:
        return 'error', 0

    result = x + 10
    return 'ok', result


@dataclasses.dataclass
class Result:  # DTO = data transfer object
    message: str
    result: int

    # нет методов


def process_v2(x: int) -> Result:
    if x < 0:
        return Result(message='error', result=0)

    result = x + 10
    return Result(message='ok', result=result)


def apply_settings(settings: tuple[str, str, str]):
    setting_a, setting_b, setting_c = settings

    # ...
    if bool(setting_a):
        print('ko-ko')


@dataclasses.dataclass
class Settings:
    setting_a: str
    setting_b: str
    setting_c: str


def apply_settings(settings: Settings):
    settings.setting_a
    settings.setting_b


my_set = {1, 3, 45, 42, 67, 99, 666, 1, 1, 1, 1}

print(my_set)

my_numbers = [1, 2, 100, 5, 5, ]
unique_numbers = sorted(list(set(my_numbers)))
print(unique_numbers)


@dataclasses.dataclass
class User:
    name: str
    home_dir: str


users = [
    User('Biba', '/home/biba'),
    User('Boba', '/home/boba'),
    User('LaBiba', '/home/labiba'),
]

found_users = [x for x in users if x.name == 'Biba']
if len(found_users) != 1:
    raise RuntimeError('koko that is bad')

user = found_users[0]

users_as_dict = {
    'Biba': User('Biba', '/home/biba'),
    'Boba': User('Boba', '/home/boba'),
    'LaBiba': User('LaBiba', '/home/labiba'),
}

users_as_dict['Biba'] = User('Biba', '/home/bibaplus')

user = users_as_dict['Biba']

users_v3 = [(len(x.name), x) for x in users]

for length, element in users_v3:
    print(length, element)

# по ключам и значениям
for k, v in users_as_dict.items():
    print(k, v)

# по ключам
for k in users_as_dict:
    print(k)

# по значениям
for v in users_as_dict.values():
    print(v)

xxx = [1, 2, 3, 5]
# v1
rnd = random.randint(0, len(xxx))
result = xxx.pop(rnd)
# 2
result = random.choice(xxx)
