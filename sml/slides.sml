(* All SML code from SMLslides.pdf, in slide order.
   Changes to slide code are marked FIX. *)

fun f(x,y) = x*x+y+1.5;

(* expressions. FIX: sqrt is Math.sqrt at top level *)
3; 3+2; Math.sqrt(2.0); not(true); true andalso false;

val three = 3;
val five = 3+2;
three + five;

fun double(x) = 2*x;
double(222);

fun max(x:int,y:int,z:int) =
  if ((x>y) andalso (x>z)) then x
  else (if (y>z) then y else z);

fun factorial(x) = if x=0 then 1
  else x*factorial(x-1);

fun gcd(m,n):int = if m=n then n
  else if m>n then gcd(m-n,n)
  else gcd(m,n-m);

val t1 = (1,2,3);
val t2 = (4,(5.0,6));
val t3 = (7,8.0,"nine");
#1(t1); #1(t2); #2(t2); #2(#2(t2)); #3(t3);

[1,2,3]; [true,false,true]; [[1,2,3],[4,5],[6]];
hd[1,2,3]; hd[[1,2],[3]]; tl[1,2,3]; tl[[1,2],[3]];
5::[]; 1::[2,3]; [1,2]::[[3],[4,5,6,7]];
[1,2,3]=[1,2,3]; [1,2]=[2,1]; tl[1] = [];

fun concat(x,y) = if x=[] then y
  else hd(x)::concat(tl(x),y);

fun length(L) =
  if (L=nil) then 0
  else 1+length(tl(L));

fun doubleall(L) =
  if L=[] then []
  else (2*hd(L))::doubleall(tl(L));

fun reverse(L) =
  if L = nil then nil
  else reverse(tl(L)) @ [hd(L)];
val reverse_if = reverse;

(* (the slide's 1.2 = 1.2 is a deliberate type error: see errors test) *)
(1,2) = (2,3); [1,2] = [1,2,3]; [1,2] <> [1,2,3];

fun reverse(nil) = nil
  | reverse(x::xs) = reverse(xs) @ [x];
val reverse_pat = reverse;

fun fact(0) = 1
  | fact(n) = n*fact(n-1);

(* FIX: slide recurses into reverse(L); it should call reverse1 *)
fun reverse1(nil) = nil
  | reverse1(x::L) = reverse1(L) @ [x];

fun apply(f,L) =
  if (L=[]) then []
  else f(hd(L))::(apply(f,tl(L)));
fun square(x) = (x:int)*x;
apply(square,[2,3,4]);
apply(double,[1,3,5,7]);
map square [2,3,4];

fun exp(x,0) = 1
  | exp(x,y) = x * exp(x,y-1);

(* FIX: slide has "exp1 x y-1", which parses as (exp1 x y)-1 and never ends *)
fun exp1 x 0 = 1
  | exp1 x y = x * exp1 x (y-1);

val pow3 = exp1 3;
val pow10 = exp1 10;

datatype Nat = Zero | Suc of Nat;
fun plus n Zero = n
  | plus n (Suc(p)) = Suc(plus n p);
fun times n Zero = Zero
  | times n (Suc(p)) = plus (times n p) n;

fun natint Zero = 0
  | natint (Suc(n)) = natint(n) + 1;
fun intnat 0 = Zero
  | intnat n = Suc(intnat(n-1));

(* FIX: underscores lost in the PDF text are restored *)
datatype 'a BinaryTree = btempty
  | bt of 'a * 'a BinaryTree * 'a BinaryTree;

fun lookup (btempty, _) = false
  | lookup(bt(root:int,left,right),x:int) =
      if (x = root) then true
      else (if (x <= root) then lookup(left,x)
            else lookup(right,x));

fun inorder (btempty) = []
  | inorder(bt(root:'a,left,right)) =
      inorder(left) @ (root :: inorder(right));
fun preorder (btempty) = []
  | preorder(bt(root:'a,left,right)) =
      root :: (preorder(left) @ preorder(right));
fun postorder (btempty) = []
  | postorder(bt(root:'a,left,right)) =
      (postorder(left) @ postorder(right)) @ (root :: []);

fun left_subtree btempty = btempty
  | left_subtree(bt(_,left,_)) = left;
fun right_subtree btempty = btempty
  | right_subtree(bt(_,_,right)) = right;

exception label_has_nil_argument;
fun label btempty = raise label_has_nil_argument
  | label(bt(value,_,_)) = value;

val Tree = bt(2,btempty,
             bt(3,btempty,
               bt(7,bt(6,bt(5,btempty,btempty),btempty),
                    bt(8,btempty,btempty))));
val Tree1 = bt(3,btempty,btempty);
val Tree2 = bt(5,bt(1,btempty,btempty),btempty);
val Tree3 = bt(7,bt(4,btempty,btempty),bt(12,btempty,btempty));
val Tree4 = bt("*",
  bt("/",
    bt("-",bt("7",btempty,btempty),bt("a",btempty,btempty)),
    bt("5",btempty,btempty)),
  bt("exp",
    bt("+",bt("a",btempty,btempty),bt("b",btempty,btempty)),
    bt("3",btempty,btempty)));
val Expression = bt("+",
  bt("*",
    bt("+",bt("2",btempty,btempty),bt("5",btempty,btempty)),
    bt("*",bt("3",btempty,btempty),bt("4",btempty,btempty))),
  bt("*",bt("1",btempty,btempty),bt("6",btempty,btempty)));

lookup(Tree,6); lookup(Tree,1); lookup(Tree,8); lookup(Tree,9); lookup(btempty,6);
inorder(Tree); preorder(Tree); postorder(Tree);
inorder(Expression); preorder(Expression); postorder(Expression);
