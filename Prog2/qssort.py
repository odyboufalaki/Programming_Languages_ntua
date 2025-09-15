import sys
from collections import deque

with open(sys.argv[1]) as f:
    lines = f.read().splitlines()

N = int(lines[0])
lista = [int(i) for i in lines[1].split()]
stack = [] #initialize stack
solved = False #initialize flag
seen = set()

def next(Move,Q,S,seq):
    Qnext = Q[:] # copy
    Snext = S[:] #copy
    seen.add((str(Q),str(S)))

    if Move == 'Q' and Q != []:
        head = Qnext.pop(0)
        Snext.append(head)
        moves.append((Qnext,Snext,seq+'Q'))


    if Move == 'S' and S != []:
        top = Snext.pop()
        Qnext.append(top)
        moves.append((Qnext,Snext,seq+'S'))
        if Snext == [] and Qnext == sorted(Qnext):
            global solved
            solved = True




#tsekaroume an einai sortarismeni eksarxis
if(lista == sorted(lista)):
    print("empty")
    exit()


head = lista.pop(0) # do 1 Q move
stack.append(head)
moves = deque([(lista,stack,'Q')]) # push tuples (queue,stack,sequence)
#diaforetika prepei na vroume diadoxi kinisewn Q kai S
while(solved == False):
    for i in range(0,len(moves)):
        temp1 = moves.popleft()
        if (str(temp1[0]),str(temp1[1])) not in seen:
            next('Q',temp1[0],temp1[1],temp1[2])
            next('S',temp1[0],temp1[1],temp1[2])
            if(solved == True):
                break

ans = moves.pop()[2]
print(ans)
