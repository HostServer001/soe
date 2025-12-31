from sys import argv
from time import perf_counter_ns


def main():
	n: Int = Int(argv()[1])
	start = perf_counter_ns()
	seo_loop(n)
	l = perf_counter_ns() - start
	print("Elapsed: " + String(l))

fn seo_loop(n: Int):
    if n <= 1:
        return
    var truth_list = build_bool_list(n)
    var num_list = build_num_list(n)

    var i: Int = 2
    while i * i <= n:
        if truth_list[i - 2]:
            var m: Int = i * i
            while m <= n:
                truth_list[m - 2] = False
                m += i
        i += 1

    var count_prime: Int = 0
    for k in num_list:
        if truth_list[k - 2]:
            print(k)
            count_prime += 1
    print("Total prime number: " + String(count_prime))

fn build_bool_list(n: Int) -> List[Bool]:
    var truth_list = List[Bool]()
    for _ in range(n - 1):
        truth_list.append(True)
    return truth_list.copy()

fn build_num_list(n: Int) -> List[Int]:
    var num_list = List[Int]()
    for i in range(2, n + 1):
        num_list.append(i)
    return num_list.copy()
