% Defining the structure as empty for a tree
empty.

% Base case for my computing the height of a tree
height(empty, 0).

% Find the height of the left subtree and the height of the left subtree and then compare them to get the trees true height
height(bt(_, HLeft, HRight), H) :-
    height(HLeft, H1), 
    height(HRight, H2),
    H is max(H1, H2) + 1.

% Base case for finding the difference in height to see if the tree is unbalanced
height_difference(empty, 0).

% Function to find the heights of the two subtrees and subtract them from one and other to see if the tree is unbalanced i.e. unbalanced if < -1 or > 1 
% This predicate follows the same principles as the height predicate

height_difference(bt(_, HLeft, HRight), Hdiff) :-
    height(HLeft, H1),
    height(HRight, H2),
    Hdiff is (H1 - H2).


% This is my right rotation fact to define what i want to happen to my avl tree when I am trying to re-balance it
right_rotation(bt(OldRoot, bt(NewRoot, NewL, NewR), Right), bt(NewRoot, NewL, bt(OldRoot, NewR, Right))).

% This is the left rotation fact also
left_rotation(bt(OldRoot, Left, bt(NewRoot, NewL, NewR)), bt(NewRoot, bt(OldRoot, Left, NewL), NewR)).



% This is my balancing predicate and as you can see there is a lot to it so i will go explain some lines separately
balance_tree(TempTree, NewTree) :- 
    height_difference(TempTree, Hdiff), % Need the height difference to check if the tree is unbalanced
    ( Hdiff > 1 ->  % The left subtree is taller if this is true
        TempTree = bt(X, Left, Right),
        height_difference(Left, LHDiff), % Check to see if there is more unbalanced parts of the left subtree
        ( LHDiff >= 0 ->
            right_rotation(TempTree, NewTree)  % If not then perform just the right rotation
        ;   left_rotation(Left, NewLeft), % If there is then we need to perform left-right rotation
            right_rotation(bt(X, NewLeft, Right), NewTree)
        )

    ; Hdiff < -1 -> % The right subtree is taller if this is true
        TempTree = bt(X, Left, Right),
        height_difference(Right, RHDiff),  % Check to see if there is more imbalances on the right subtree
        ( RHDiff =< 0 ->
            left_rotation(TempTree, NewTree) % If not perform a left rotation
        ;   right_rotation(Right, NewRight), % If there is then perform a right-left rotation
            left_rotation(bt(X, Left, NewRight), NewTree)
        )

    ;NewTree = TempTree 
    ).

% This is the base case that creates a new tree if the tree is empty with Num as the root
insert(Num, empty, bt(Num, empty, empty)).

% Predicate to sort the numbers into the correct position in the trees 
insert(Num , bt(Y , L, R), NewTree) :- 
    (Num =< Y -> 
        insert(Num, L, NewL), TempTree = bt(Y, NewL, R)  % If Num is less than Y then place it in the left subtree
    ;   insert(Num, R, NewR), TempTree = bt(Y, L, NewR)  % If Num is greater than Y then place it in the right subtree
    ),
    balance_tree(TempTree, NewTree). % Once everything is inserted correctly make sure the tree is balanced


% Call the display predicate from the recursion depth of 0
display(Tree):-
    display(Tree, 0).

% Then another base case
display(empty, _).

% Then this will display the avl tree from an inorder-traversal with indentation based off the recursion depth 
display(bt(Value, Left, Right), RecDepth):-
    RD is RecDepth + 1, % incrementing the recursion depth
    display(Right, RD), % doing the right subtree first 
    tab(RecDepth * 3), % tabbing based off the recursion depth
    write(Value), nl, % writing the value of the tree and sending a newline to standard output
    display(Left, RD). % then displaying the left subtree
