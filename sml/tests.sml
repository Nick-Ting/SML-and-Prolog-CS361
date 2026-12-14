use "sml/slides.sml";
val passed = ref 0;  val failed = ref 0;
fun check name ok =
  if ok then (passed := !passed + 1; print ("PASS " ^ name ^ "\n"))
  else (failed := !failed + 1; print ("FAIL " ^ name ^ "\n"));
fun near(a:real,b) = Real.abs(a-b) < 1E~9;

check "f" (near(f(2.0,3.0),8.5) andalso near(f(0.0,0.0),1.5) andalso near(f(~2.0,0.0),5.5));
check "double" (double 222 = 444 andalso double 0 = 0 andalso double ~7 = ~14);
check "max all orderings" (List.all (fn (a,b,c) => max(a,b,c) = 3)
  [(1,2,3),(1,3,2),(2,1,3),(2,3,1),(3,1,2),(3,2,1),(3,3,1),(3,1,3),(1,3,3),(3,3,3)]);
check "factorial" (map factorial [0,1,5,10] = [1,1,120,3628800]);
check "gcd slide values" (gcd(12,30)=6 andalso gcd(1,20)=1 andalso gcd(126,2357)=1 andalso gcd(125,56345)=5);
check "tuples" (#1 t1 = 1 andalso #1 t2 = 4 andalso #2(#2 t2) = 6 andalso #3 t3 = "nine");
check "list ops" (hd[1,2,3]=1 andalso tl[1,2,3]=[2,3] andalso 1::[2,3]=[1,2,3] andalso tl[1]=[]);
check "concat cases" (concat([1,2],[3])=[1,2,3] andalso concat([],[1,2])=[1,2]
  andalso concat([1,2],[])=[1,2] andalso concat([]:int list,[])=[]);
check "3 reverses" (let val a=[1,2,3] val r=[3,2,1]
  in reverse_if a = r andalso reverse_pat a = r andalso reverse1 a = r end);
check "apply/map" (apply(square,[2,3,4])=[4,9,16] andalso apply(double,[1,3,5,7])=[2,6,10,14]
  andalso apply(square,[])=[]);
check "exp = exp1" (List.all (fn x => List.all (fn y => exp(x,y)=exp1 x y) [0,1,2,3,4,5,6]) [~3,~1,0,1,2,7]);
check "plus/times 0..20" (List.all (fn a => List.all (fn b =>
  natint(plus (intnat a) (intnat b)) = a+b andalso natint(times (intnat a) (intnat b)) = a*b)
  (List.tabulate(21, fn i=>i))) (List.tabulate(21, fn i=>i)));
check "lookup 0..20" (List.all (fn x => lookup(Tree,x) = List.exists (fn y=>y=x) [2,3,5,6,7,8])
  (List.tabulate(21, fn i=>i)));
check "Tree traversals" (inorder Tree=[2,3,5,6,7,8] andalso preorder Tree=[2,3,7,6,5,8]
  andalso postorder Tree=[5,6,8,7,3,2]);
check "Expression inorder" (inorder Expression=["2","+","5","*","3","*","4","+","1","*","6"]);
check "Expression preorder" (preorder Expression=["+","*","+","2","5","*","3","4","*","1","6"]);
check "Expression postorder" (postorder Expression=["2","5","+","3","4","*","*","1","6","*","+"]);
check "label empty raises" ((ignore (label (btempty:int BinaryTree)); false)
  handle label_has_nil_argument => true);
print ("\nTOTAL passed=" ^ Int.toString(!passed) ^ " failed=" ^ Int.toString(!failed) ^ "\n");
