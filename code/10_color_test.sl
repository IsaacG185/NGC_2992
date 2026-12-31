% Do the NuSTAR colours change over time?  Run:  color_tests;
% A reduced value near 1 means the changes are consistent with noise.

define color_test(name, x, e) {
  variable w = 1/e^2, m = sum(x*w)/sum(w), n = length(x);
  variable c = sum((x-m)^2*w), a = sum(x)/n;
  vmessage("%-16s bins=%3d mean=%7.4f scatter=%.4f error=%.4f chi2=%7.1f dof=%3d reduced=%.2f", name, n, m, sqrt(sum((x-a)^2)/(n-1)), sqrt(sum(e^2)/n), c, n-1, c/(n-1));
}
define color_tests() {
  s_c;
  color_test("905 cxy", cxy.cons, cxy.err);
  color_test("905 cyz", cyz.cons, cyz.err);
  color_test("905 cxz", cxz.cons, cxz.err);
  color_test("905 total rate", sum_rates.rate, sum_rates.err);
  color_test("601 cxy", gb_cxy.cons, gb_cxy.err);
  color_test("601 cyz", gb_cyz.cons, gb_cyz.err);
  color_test("601 cxz", gb_cxz.cons, gb_cxz.err);
  color_test("601 total rate", gb_sum_rates.rate, gb_sum_rates.err);
}
