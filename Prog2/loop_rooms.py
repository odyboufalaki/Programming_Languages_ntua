import sys
with open(sys.argv[1]) as f:
    lines = f.read().splitlines()

N,M = map(int,lines[0].split())
maze = list(map(list,lines[1:]))


xcordinates=[]
ycordinates=[]
ptr = -1

for i in range(0,M):

    if(maze[0][i]=='U'):
        xcordinates.append(0)
        ycordinates.append(i)
        ptr = ptr + 1

    if(maze[N-1][i]=='D'):
        xcordinates.append(N-1)
        ycordinates.append(i)
        ptr = ptr + 1

for i in range(0,N):

    if(maze[i][0]=='L'):
        xcordinates.append(i)
        ycordinates.append(0)
        ptr = ptr + 1

    if(maze[i][M-1]=='R'):
        xcordinates.append(i)
        ycordinates.append(M-1)
        ptr = ptr + 1

good_rooms = ptr + 1

while xcordinates != [] and ycordinates != []:
    line = xcordinates.pop()
    column = ycordinates.pop()

	#koitaw deksia
    if(column<=M-2 and maze[line][column+1]=='L'):
	    good_rooms = good_rooms+1
	    xcordinates.append(line)
	    ycordinates.append(column+1)

	#koitaw aristera
    if(column>=1 and maze[line][column-1]=='R'):
	    good_rooms = good_rooms + 1
	    xcordinates.append(line)
	    ycordinates.append(column-1)

    #koitaw panw mou ti leei to keli
    if(line>=1 and maze[line-1][column]=='D'):
	    good_rooms = good_rooms + 1
	    ycordinates.append(column)
	    xcordinates.append(line-1)

	#koitaw katw mou ti leei to keli
    if(line<=N-2 and maze[line+1][column]=='U'):
	    good_rooms = good_rooms + 1
	    ycordinates.append(column)
	    xcordinates.append(line+1)


print(N*M-good_rooms)
