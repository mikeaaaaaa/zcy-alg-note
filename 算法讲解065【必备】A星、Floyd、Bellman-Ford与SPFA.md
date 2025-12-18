<!-- Slide number: 1 -->
# A星
前置知识:
讲解059-建图、链式前向星
讲解062-宽度优先遍历
讲解064-Dijkstra算法
讲解059~讲解065都是【必备】课程有关图的内容，建议从头开始学习

注意：
【必备】标签下的课程，都是最基础、最高频的内容
有关图的更多内容，会在后续【扩展】、【挺难】标签下的课程中继续讲述
左程云

<!-- Slide number: 2 -->
# A星
==A*算法，指定源点，指定目标点，求源点到达目标点的最短距离==

Dijkstra 算法是求原点到所有其他点的最短距离；

增加了**当前点到终点的预估函数**
在堆中根据 **从源点出发到达当前点的距离+当前点到终点的预估距离** 来进行排序
剩下的所有细节和Dijskra算法完全一致

**预估函数要求：当前点到终点的预估距离 <= 当前点到终点的真实最短距离**
预估函数是一种吸引力
1）合适的吸引力可以提升算法的速度，吸引力过强会出现错误
2）保证 预估距离 <= 真实最短距离 的情况下，尽量接近真实最短距离，可以做到功能正确 且 最快

预估终点距离经常选择： （大部分时候这个预估函数是没有的，那种平面地图，可以使用曼哈顿距离）

+ 曼哈顿距离：平面网格图只能上下左右走
+ 欧式距离：Math.sqrt(Math.pow(x2-x1),Math.pow(y2-y1));
+ 对角线距离：平面网格图，除了上下左右，还能斜线走，dis = Math.max(Math.abs(x1-x2),Math.abs(y1-y2))  这个需要画图理解一下！

==因此二维网格图，能用，一般的有向图无法使用，因为 一般有向图无法提供预估函数==

![image-20251216101856813](https://raw.githubusercontent.com/mikeaaaaaa/cloudimg/main/img/1765851537066-b24efaf323291f7ec5fe65027beab6b4.png)



> 这里对三种求距离的算法进行对比：
>
> 1、宽度优先遍历 BFS：从某个点开始，不断向四周扩展，直到遇到目标点（像水面投了一个石子）
>
> 2、Dxx 算法：和 bfs 一样，小根堆里放了大量的节点，每次弹出最小距离，然后把周围的边尝试塞进去，本质也是向四周扩散直到到达目标点； 并且还引入和额外的大根堆，空间复杂度还比 BFS 更高了；还引入了 n*logn 的复杂度
>
> 3、A*算法：和Dxx 算法区别就是插入小根堆时的，数值；某种意义上，Dij 算法是特殊的 A*算法，只是估计函数的值永远为 0；
>
> 4、A*在时间复杂度是一致的；但是常数时间上优化是巨大的！！！！

```python
// 模板
public class Solution{
    public static int[] moves = new int[]{0,1,0,-1,0};
    public static intminDistance(int[][] grid, int startX, int startY, int endX, int endY){
        if(grid[startX][startY] == 0 || grid[endX][endY] == 0){
            return -1;
        }
        int m = grid.length;
        int n = grid[0].length;
        int[][] distances = new int[m][n];
        for(int i =0;i < nm;i ++){
            Arrays.fill(distances[i],Integer.MAX_VALUE);
        }
        
        // 初始化
        distance[startX][startY] = 1 + calDistance(startX,startY,endX,endY);
        boolean[][] visited = new boolean[m][n];
        priorityQueue<int[]> queue = new Priority<int[]>((a,b)->a[2]-b[2]);
        queue.offer(new int[]{startX,startY,1});
        while(!queue.isEmpty()){
            int[] to  = queue.poll();
            if(to[0] == endX && to[1] == endY){
                return to[2];
            } 
            // 很重要的一步，别忘了已访问的不再访问
            if(visited[to[0]][to[1]] == true){
                continue;
            }
            visited[to[0]][to[1]] = true;
            // 遍历所有的边
            for(int i =0 ;i < 4;i++){
                int nx = to[0] + moves[i];
                int ny = to[1] + moves[i+1];
                if(x >=0 && y >=0 && nx <m && ny < n && grid[nx][ny] == 1 && visted[nx][ny] == false && distances[nx][ny] > distances[to[0]][to[1]] + 1){
                    distances[nx][ny] = distances[to[0]][to[1]] + 1;
                    queue.offer(new int[]{nx,ny,distances[nx][ny] + calDistance(nx,ny,endX,endY)});
                }
            }
            
        }
        return -1;
    }
    
    // 曼哈顿距离
    public static calDistance(int x, int y, int x1, int y1){
        return Math.abs(x-x1) + Math.abs(y-y1);
    }
}
```



# Floyd
Floyd算法，得到图中**任意两点之间的最短距离**
==**时间复杂度O(n^3)，空间复杂度O(n^2)，常数时间小，容易实现**==

可以看到复杂度还非常高的，因此只能用于节点 100 左右的小图；

==适用于任何图，不管有向无向、不管边权正负、但是不能有负环（保证最短路存在）==

dij 算法不允许有负边，但是 Floyd 允许有负边，只是不能有负环！！！ 

**如果有负环**：那我只要绕着这个环一直绕啊绕，距离可以变得无穷无尽小！！！

过程简述:
distance[i][j]表示i和j之间的最短距离
distance[i][j] = min ( distance[i][j] , distance[i][k] + distance[k][j])
枚举所有的k即可，实现时一定要最先枚举跳板！
左程云

<!-- Slide number: 4 -->

>算法非常简单！就是枚举每一个点，当做跳点，是否可以让任意某两点之间的距离缩短！
>
>非常好理解，并且最好使用==邻接矩阵==的建图方法最为简单！

模板：

```python
public class Solution{
    public static int n;
    public static int[][] grid = new int[n][n];
    pulic static void build(){
        // 初始化图
        for(int i=0;i <n;i++){
            Arrays.fill(grid[i],Integer.MAX_VALUE);
        }
    }
    public static void floyd(){
        // On3 的过程,3 层 for 循环
        // 邻接矩阵的写法，此时如果两者之间没有边，则将边权值设置为 Integer.max_value;
        // 枚举每一个跳板
        for(int bridge = 0;bridge < n;bridge++){
            for(int i =0;i < n;i++){
                for(int j =0;j < n;j++){
                   // i -> ...bridge...->j
                    // grid[i][j]能不能缩短
                    // grid[i][i] > grid[i][bridge] + grid[bridge][j]
                    if(grid[i][bridge]!=Integer.MAX_VALUE 
                       && grid[bridge][j]!=Integer.MAX_VALUE
                      &&grid[i][i] > grid[i][bridge] + grid[bridge][j] ){
                        // 不为最大值，值得一试
                        grid[i][i] = grid[i][bridge] + grid[bridge][j];
                    }
                }
            }
        }
    }
}
```



# Bellman-Ford
Bellman-Ford算法，==解决可以有负权边但是不能有负环（保证最短路存在）的图，单源最短路算法==

注意这是 **单源最短路径**，和 dij 算法场景相同，只是对于图，可以有负边！（依然不能有负环）

松弛操作：某条边 **x->y** 的边，能否让**start 点到y 点的距离变短**,能就表示松弛，这是所有最短路径的基本思路，只是在这个方法中总结成了：**松弛操作**
假设源点为A，从A到任意点F的最短距离为distance[F]
假设从点P出发某条边，去往点S，边权为W
如果发现，distance[P] + W < distance[S]，也就是通过该边可以让distance[S]变小
那么就说，P出发的这条边对点S进行了松弛操作

Bellman-Ford过程
**1，每一轮考察每条边，每条边都尝试进行松弛操作，那么若干点的distance会变小**(==最多是 n-1 轮，因为最短路如果存在，那么一定设计 n 个点，涉及 n-1 条边，如果 n-1 轮还没找到最短路，那么就是没有答案！==)
**2，当某一轮发现不再有松弛操作出现时，算法停止**
左程云

>1、在我看来，这个贝尔曼算法和佛洛依德算法一样，都是枚举所有可能！思路非常简单！！！
>
>2、和 dij 算法对比唯一的优势：边可以试负值！dij 的复杂度为mlogm 比这个低多了！！
>
>3、有一个重要推论：**如果第 n 轮依然存在松弛操作，那么必然有负环**
>
>4、当有**最短路径边的数量限制**时，也只能用这个算法！

Bellman-Ford算法应用（Leetcode）
测试链接 : https://leetcode.cn/problems/cheapest-flights-within-k-stops/

```python
//这道题关键，在于这个 k 如何限制，在之前学习的各种最短路径算法中，只有宽度优先是和最短路径边数量有关，但是明显不适用这题，因此就得靠这个贝尔曼算法；
// 关键在于：如何保证，每轮只更改最短路径上的一条边？再来一个 next 数组！
// 有一定难度，关键在与理解for(edge : flights)循环中，什么时候应该使用 next，什么时候应该使用 distance来保证么次只修改路径上的一条边！！！
```

```python
class Solution {
    public int findCheapestPrice(int n, int[][] flights, int src, int dst, int k) {
        int[] distance = new int[n];
        Arrays.fill(distance,Integer.MAX_VALUE);
        // 初始化
        distance[src] = 0;
        for(int i =0;i <=k;i++){
            // 1 个中转对应 2 条边，k 个中转对应 k+1 条边，因此这里是 <= k
            int[] next = Arrays.copyOf(distance,n);
            for(int[] edge : flights){
                // 尝试这条边，是否可以让路径变短！
                if(distance[edge[0]] != Integer.MAX_VALUE){
                    next[edge[1]] = Math.min(next[edge[1]], distance[edge[0]] + edge[2]);
                }
            }
            distance = next;
        }
        return distance[dst] == Integer.MAX_VALUE ? -1 : distance[dst];
    }
}
```



<!-- Slide number: 5 -->
# Bellman-Ford
Bellman-Ford算法时间复杂度
假设点的**数量为N，边的数量为M，每一轮时间复杂度O(M)**
最短路存在的情况下，因为1次松弛操作会使1个点的最短路的边数+1
而从源点出发到任何点的最短路最多走过全部的n个点，所以松弛的轮数必然 <= n - 1
所以Bellman-Ford算法**时间复杂度O(M*N)**

重要推广：**判断从某个点出发能不能到达负环**
上面已经说了，如果从A出发存在最短路（没有负环），那么松弛的轮数必然 <= n - 1
而如果从A点出发到达一个负环，那么松弛操作显然会无休止地进行下去
所以，如果发现从A点出发，在第n轮时松弛操作依然存在，说明从A点出发能够到达一个负环
左程云

<!-- Slide number: 6 -->
