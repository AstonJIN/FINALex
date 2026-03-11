# 工程数学

# 线性代数

# 第六版

同济大学数学系编

# 工程数学

# 线性代数

# 第六版

# 同济大学数学系编

GONGCHENG SHUXUE XIANXING DAISHU

# 内容提要

本书由同济大学数学系多位教师历经近两年时间反复修订而成。此次修订依据工科类本科线性代数课程教学基本要求（以下简称教学基本要求），参照近年来线性代数课程及教材建设的经验和成果，在内容的编排、概念的叙述、方法的应用等诸多方面作了修订，使全书结构更趋流畅，主次更加分明，论述更通俗易懂，因而更易教易学，也更适应当前的本科线性代数课程的教学。

本书内容包括行列式、矩阵及其运算、矩阵的初等变换与线性方程组、向量组的线性相关性、相似矩阵及二次型、线性空间与线性变换六章，各章均配有相当数量的习题，书末附有习题答案。一至五章（除用小字排印的内容外）完全满足教学基本要求，教学时数约34学时。一至五章中用小字排印的内容供读者选学，第六章带有较多的理科色彩，供对数学要求较高的专业选用。

本书可供高等院校各工程类专业使用，包括诸如管理工程、生物工程等新兴工程类专业，也可供自学者、考研者和科技工作者阅读。

# 图书在版编目（CIP）数据

工程数学.线性代数/同济大学数学系编.-6版. --北京：高等教育出版社，2014.6（2015.1重印）

ISBN 978-7-04-039661-4

I. ①工…Ⅱ. ①同…Ⅲ. ①工程数学-高等学校-教材②线性代数-高等学校-教材Ⅳ. ①TB11

中国版本图书馆CIP数据核字（2014）第099716号

策划编辑王强

责任编辑蒋青

封面设计 王凌波

版式设计 余杨

插图绘制 宗小梅

责任校对 宗小梅

责任印制 韩刚

<table><tr><td>出版发行</td><td>高等教育出版社</td><td>网 址</td><td>http://www.hep.edu.cn</td></tr><tr><td>社 址</td><td>北京市西城区德外六街4号</td><td></td><td>http://www.hep.com.cn</td></tr><tr><td>邮政编码</td><td>100120</td><td>网上订购</td><td>http://www.landraco.com</td></tr><tr><td>印 刷</td><td>保定市中画美凯印刷有限公司</td><td></td><td>http://www.landraco.com.cn</td></tr><tr><td>开 本</td><td>787mm×960mm 1/16</td><td></td><td></td></tr><tr><td>印 张</td><td>11.25</td><td>版 次</td><td>1981年11月第1版</td></tr><tr><td>字 数</td><td>200千字</td><td></td><td>2014年6月第6版</td></tr><tr><td>购书热线</td><td>010-58581118</td><td>印 次</td><td>2015年1月第3次印刷</td></tr><tr><td>咨询电话</td><td>400-810-0598</td><td>定 价</td><td>17.10元</td></tr></table>

本书如有缺页、倒页、脱页等质量问题，请到所购图书销售部门联系调换

版权所有 侵权必究

物料号 39661-00

# 第六版前言

这次修订的主要工作是：（1）适当调整一些章节的编排和内容，使全书结构更趋合理；（2）对一些较为深刻且重要的概念增加了一些引导性和解说性的文字，增强了可读性；（3）弥补了几处疏漏，使推理、解题更为顺畅；（4）习题也作了少量的增删。总之，这次修订在保持原有体系和框架的基础上，在满足工科类本科数学基础课程教学基本要求的前提下，使本书更加易教易学，更加贴近于当前的教学实践。

这次修订工作由同济大学数学系骆承钦、胡志庠、靳全勤三位同志承担。

同济大学邵嘉裕教授和单海英、张莉同志以及同济大学浙江学院潘雪军同志对本书第五版提出了许多修改意见，谨在此对他们表示深切的谢意。

本书已入选第一批“十二五”普通高等教育本科国家级规划教材。对于教育部有关部门、高等教育出版社和同济大学有关部门对本书的关心和扶植，谨在此表示衷心的感谢。

编者

2013年4月

# 第五版前言

本书第五版是在第四版的基础上，参照近期修订的工科类本科数学基础课程教学基本要求（以下简称教学基本要求），并考虑当前教学的实际情况，进行修订而成的。

这次修订的主导思想是：在满足教学基本要求的前提下，适当降低理论推导的要求，注重解决问题的矩阵方法。为此，除第六章仍加*号而外，对第一章至第五章中的部分内容（例如：为证明行列式的基本性质而引入的排列对换的知识，为证明矩阵初等变换的基本性质而引入的初等矩阵的知识，以及某些定理的证明）改为用小字排印，以表明它们为非必读内容，从而有利于在限定的学时内更好地掌握教学基本要求所规定的内容。这些用小字排印或加*号的内容，供有较高要求的读者选学。此外，修订时对例题和习题也作了适当的调整。

这次修订工作仍由同济大学骆承钦同志承担。

在教育部高教司和高等教育出版社的支持下，本书列入普通高等教育“十一五”国家级规划教材。同时，本书也列入高等教育出版社“高等教育百门精品课程教材建设”项目和同济大学教材建设规划。对于教育部高教司、高等教育出版社和同济大学有关部门对本书的关心和扶植，谨在此表示衷心的感谢。

编者

2007年1月

# 第四版前言

本书第三版自1999年出版以来，广大读者和使用本书的同行们对于它的编写体系，即先建立线性方程组理论、后讨论向量组的线性相关性的体系，都表示赞同，认为这样的编排有利于理解线性代数的抽象知识，降低了学习本课程的难度。因此在这次修订时，我们保留了原来的体系，仅对其中几处作了次序的调整，以使叙述更加顺畅；在文字上也作了少许修改，并增加了一些解说性的段落，以使论述更加通俗易懂；此外还调整并增加了部分例题和习题，其中有些选自近年研究生入学考试的试题。

这次修订工作仍由同济大学骆承钦同志承担。

编者

2003年2月

# 第三版前言

本书第二版自1991年出版以来，广大读者和使用本书的同行们对本书提出了许多修改意见，我们谨在此向关心本书和对本书提出宝贵意见的同志们表示衷心的感谢。

这次修订，在第一章增加了二阶与三阶行列式，以加强与中学教学内容的衔接；第二章增加了少量关于矩阵及其运算的实际背景的内容；第三、四两章作了彻底更换理论体系的修改。新的第三章先引进矩阵的初等变换和秩的概念，证明了初等变换不改变矩阵的秩，然后藉此建立线性方程组有惟一解和有无穷多解的充分必要条件，解决了线性方程组的求解问题。新的第四章讨论向量组的线性相关性，由于有了矩阵和线性方程组的理论，使这一讨论大为简化，从而达到化难为易的目的。

这次修订工作仍由同济大学骆承钦同志承担。

天津大学齐植兰教授和北京理工大学史荣昌教授详细审阅了本修订稿，并提出了许多改进的意见，谨在此表示衷心的感谢。此外，还要感谢教育部高教司教材处和高等教育出版社对本书的关心和扶植。

编者

1998年8月

# 第二版前言

本书第一版自1982年出版以来，我们采用它作为教材，已经经历了多次的教学实践。这次我们根据在实践中积累的一些经验，并吸取使用本书的同行们所提出的宝贵意见，将它的部分内容作了修改，成为第二版。

这次修订，对第三章和第四章改动稍大，第一、二、五章也有改动，并增加了少量习题。此外，对超出国家教委于1987年审定的高等工业学校“线性代数课程教学基本要求”的内容加了*号。这次修订工作仍由同济大学骆承钦同志承担。

北京印刷学院盛祥耀教授详细审阅了本修订稿，并提出了许多改进的意见，谨在此表示衷心的感谢。此外，我们还向关心本书和对本书第一版提出宝贵意见的同志们表示深切的谢意。

编者

1990年12月

# 第一版前言

同济大学数学教研室主编的《高等数学》（1978年第1版）年前决定修订再版，其中的第十三章线性代数决定单独成书，以便应用。为此，由同济大学骆承钦同志把《高等数学》第十三章改编成本书。在改编时，对原教材作了较多的修改与补充，以期能较为符合1980年制订的教学大纲的要求。

本书介绍线性代数的一些基本知识，可作为高等工业院校工程数学“线性代数”课程的试用教材和教学参考书。本书前五章教学时数约34学时，第六章较多地带有理科的色彩，供对数学要求较高的专业选用。各章配有少量习题，书末附有习题答案。

参加本书审稿的有上海海运学院陆子芬教授（主审），浙江大学盛骤、孙玉麟等同志。他们认真审阅了原稿，并提出了不少改进意见，对此我们表示衷心感谢。

编者

1981年11月

# 目 录

# 第1章 行列式

$\S 1$  二阶与三阶行列式

$\S 2$  全排列和对换

$\S 3$ $n$  阶行列式的定义

$\S 4$  行列式的性质

$\S 5$  行列式按行（列）展开

习题一 21

# 第2章 矩阵及其运算 24

$\S 1$  线性方程组和矩阵 … 24

$\S 2$  矩阵的运算 … 29

$\S 3$  逆矩阵 … 39

$\S 4$  克拉默法则 44

$\S 5$  矩阵分块法 … 46

习题二 52

# 第3章 矩阵的初等变换与线性方程组 56

$\S 1$  矩阵的初等变换 … 56

$\S 2$  矩阵的秩 … 66

$\S 3$  线性方程组的解 … 71

习题三 77

# 第4章 向量组的线性相关性 81

$\S 1$  向量组及其线性组合 … 81

$\S 2$  向量组的线性相关性 … 87

$\S 3$  向量组的秩 91

$\S 4$  线性方程组的解的结构 … 96

$\S 5$  向量空间 104

习题四 109

# 第5章 相似矩阵及二次型 … 114

$\S 1$  向量的内积、长度及正交性 … 114

$\S 2$  方阵的特征值与特征向量 … 120

 § 3 相似矩阵 ………………………………………… 124

$\S 4$  对称矩阵的对角化 … 127

 § 5 二次型及其标准形 ………………………………………… 130

 § 6 用配方法化二次型成标准形 ………………………………………… 135

$\S 7$  正定二次型 … 136

习题五 138

# \*第6章 线性空间与线性变换 142

$\S 1$  线性空间的定义与性质 142

$\S 2$  维数、基与坐标 … 146

$\S 3$  基变换与坐标变换 … 148

$\S 4$  线性变换 150

$\S 5$  线性变换的矩阵表示式 153

习题六 157

# 部分习题答案 160

# 第1章 行列式

行列式是线性代数中常用的工具. 本章主要介绍  $n$  阶行列式的定义、性质及其计算方法.

# § 1 二阶与三阶行列式

# 一、二元线性方程组与二阶行列式

用消元法解二元线性方程组

$$
\left\{ \begin{array}{l} a _ {1 1} x _ {1} + a _ {1 2} x _ {2} = b _ {1}, \\ a _ {2 1} x _ {1} + a _ {2 2} x _ {2} = b _ {2}. \end{array} \right. \tag {1}
$$

为消去未知数  $x_{2}$  ，以  $a_{22}$  与  $a_{12}$  分别乘上列两方程的两端，然后两个方程相减，得

$$
\left(a _ {1 1} a _ {2 2} - a _ {1 2} a _ {2 1}\right) x _ {1} = b _ {1} a _ {2 2} - a _ {1 2} b _ {2};
$$

类似地，消去  $x_{1}$  ，得

$$
\left(a _ {1 1} a _ {2 2} - a _ {1 2} a _ {2 1}\right) x _ {2} = a _ {1 1} b _ {2} - b _ {1} a _ {2 1}.
$$

当  $a_{11}a_{22} - a_{12}a_{21}\neq 0$  时，求得方程组（1）的解为

$$
x _ {1} = \frac {b _ {1} a _ {2 2} - a _ {1 2} b _ {2}}{a _ {1 1} a _ {2 2} - a _ {1 2} a _ {2 1}}, \quad x _ {2} = \frac {a _ {1 1} b _ {2} - b _ {1} a _ {2 1}}{a _ {1 1} a _ {2 2} - a _ {1 2} a _ {2 1}}. \tag {2}
$$

（2）式中的分子、分母都是四个数分两对相乘再相减而得，其中分母  $a_{11}a_{22} = a_{12}a_{21}$  是由方程组（1）的四个系数确定的，把这四个数按它们在方程组（1）中的位置，排成二行二列（横排称行、竖排称列）的数表

$$
a _ {1 1} \quad a _ {1 2} \tag {3}
$$

$$
\begin{array}{c c} a _ {2 1} & a _ {2 2}, \end{array}
$$

表达式  $a_{11}a_{22} - a_{12}a_{21}$  称为数表（3）所确定的二阶行列式，并记作

$$
\left| \begin{array}{l l} a _ {1 1} & a _ {1 2} \\ a _ {2 1} & a _ {2 2} \end{array} \right|. \tag {4}
$$

数  $a_{ij} (i = 1,2; j = 1,2)$  称为行列式(4)的元素或元. 元素  $a_{ij}$  的第一个下标  $i$  称为行标，表明该元素位于第  $i$  行；第二个下标  $j$  称为列标，表明该元素位于第  $j$

列.位于第  $i$  行第  $j$  列的元素称为行列式（4）的  $(i,j)$  元

上述二阶行列式的定义，可用对角线法则来记忆.参看图1.1，把  $a_{11}$  到  $a_{22}$  的

实连线称为主对角线，  $a_{12}$  到  $a_{21}$  的虚连线称为副对角线，于是二阶行列式便是主对角线上的两元素之积减去副对角线上两元素之积所得的差.

![](file:///Users/jance/MinerU/线性代数（第六版） (同济大学数学系) (z-library.sk, 1lib.sk, z-lib.sk).pdf-9a8cf768-e6c4-404e-a7ec-592023abdf92/images/ef693ccb127f7041345e49f211bc5c5af266d67fc72414ef49a5e9592b0fa067.jpg)



图1.1


利用二阶行列式的概念，（2）式中  $x_{1}, x_{2}$  的分子也可写成二阶行列式，即

$$
b _ {1} a _ {2 2} - a _ {1 2} b _ {2} = \left| \begin{array}{l l} b _ {1} & a _ {1 2} \\ b _ {2} & a _ {2 2} \end{array} \right|, \quad a _ {1 1} b _ {2} - b _ {1} a _ {2 1} = \left| \begin{array}{l l} a _ {1 1} & b _ {1} \\ a _ {2 1} & b _ {2} \end{array} \right|.
$$

若记

$$
D = \left| \begin{array}{l l} a _ {1 1} & a _ {1 2} \\ a _ {2 1} & a _ {2 2} \end{array} \right|, \quad D _ {1} = \left| \begin{array}{l l} b _ {1} & a _ {1 2} \\ b _ {2} & a _ {2 2} \end{array} \right|, \quad D _ {2} = \left| \begin{array}{l l} a _ {1 1} & b _ {1} \\ a _ {2 1} & b _ {2} \end{array} \right|,
$$

那么（2）式可写成

$$
x _ {1} = \frac {D _ {1}}{D} = \frac {\left| \begin{array}{l l} b _ {1} & a _ {1 2} \\ b _ {2} & a _ {2 2} \end{array} \right|}{\left| \begin{array}{l l} a _ {1 1} & a _ {1 2} \\ a _ {2 1} & a _ {2 2} \end{array} \right|}, \quad x _ {2} = \frac {D _ {2}}{D} = \frac {\left| \begin{array}{l l} a _ {1 1} & b _ {1} \\ a _ {2 1} & b _ {2} \end{array} \right|}{\left| \begin{array}{l l} a _ {1 1} & a _ {1 2} \\ a _ {2 1} & a _ {2 2} \end{array} \right|}.
$$

注意这里的分母  $D$  是由方程组（1）的系数所确定的二阶行列式（称系数行列式）， $x_{1}$  的分子  $D_{1}$  是用常数项  $b_{1}, b_{2}$  替换  $D$  中第 1 列的元素  $a_{11}, a_{21}$  所得的二阶行列式， $x_{2}$  的分子  $D_{2}$  是用常数项  $b_{1}, b_{2}$  替换  $D$  中第 2 列的元素  $a_{12}, a_{22}$  所得的二阶行列式.

例1 求解二元线性方程组

$$
\left\{ \begin{array}{l} 3 x _ {1} - 2 x _ {2} = 1 2, \\ 2 x _ {1} + x _ {2} = 1. \end{array} \right.
$$

解由于

$$
D = \left| \begin{array}{c c} 3 & - 2 \\ 2 & 1 \end{array} \right| = 3 - (- 4) = 7 \neq 0,
$$

$$
D _ {1} = \left| \begin{array}{c c} 1 2 & - 2 \\ 1 & 1 \end{array} \right| = 1 2 - (- 2) = 1 4,
$$

$$
D _ {2} = \left| \begin{array}{c c} 3 & 1 2 \\ 2 & 1 \end{array} \right| = 3 - 2 4 = - 2 1,
$$

因此

$$
x _ {1} = \frac {D _ {1}}{D} = \frac {1 4}{7} = 2, \quad x _ {2} = \frac {D _ {2}}{D} = \frac {- 2 1}{7} = - 3.
$$

# 二、三阶行列式

定义1 设有9个数排成3行3列的数表

$$
\begin{array}{l} \begin{array}{c c c} a _ {1 1} & a _ {1 2} & a _ {1 3} \end{array} \\ a _ {2 1} \quad a _ {2 2} \quad a _ {2 3} \tag {5} \\ a _ {3 1} \quad a _ {3 2} \quad a _ {3 3}, \\ \end{array}
$$

记

$$
\begin{array}{l} \left| \begin{array}{l l l} a _ {1 1} & a _ {1 2} & a _ {1 3} \\ a _ {2 1} & a _ {2 2} & a _ {2 3} \\ a _ {3 1} & a _ {3 2} & a _ {3 3} \end{array} \right| \\ = a _ {1 1} a _ {2 2} a _ {3 3} + a _ {1 2} a _ {2 3} a _ {3 1} + a _ {1 3} a _ {2 1} a _ {3 2} - a _ {1 1} a _ {2 3} a _ {3 2} - a _ {1 2} a _ {2 1} a _ {3 3} - a _ {1 3} a _ {2 2} a _ {3 1}, \tag {6} \\ \end{array}
$$

（6）式称为数表（5）所确定的三阶行列式

上述定义表明三阶行列式含6项，每项均为不同行不同列的三个元素的乘积再冠以正负号，其规律遵循图1.2所示的对角线法则：图中有三条实线看做是平行于主对角线的连线，三条虚线看做是平行于副对角线的连线，实线上三元素的乘积冠正号，虚线上三元素的乘积冠负号。

![](file:///Users/jance/MinerU/线性代数（第六版） (同济大学数学系) (z-library.sk, 1lib.sk, z-lib.sk).pdf-9a8cf768-e6c4-404e-a7ec-592023abdf92/images/5152a4841a4db9e51ab13275a741422ea185c9a5b9ad751bf8dd2d707547fb70.jpg)



图1.2


例2 计算三阶行列式

$$
D = \left| \begin{array}{c c c} 1 & 2 & - 4 \\ - 2 & 2 & 1 \\ - 3 & 4 & - 2 \end{array} \right|.
$$

解 按对角线法则，有

$$
\begin{array}{l} D = 1 \times 2 \times (- 2) + 2 \times 1 \times (- 3) + (- 4) \times (- 2) \times 4 - \\ 1 \times 1 \times 4 - 2 \times (- 2) \times (- 2) - (- 4) \times 2 \times (- 3) \\ = - 4 - 6 + 3 2 - 4 - 8 - 2 4 = - 1 4. \\ \end{array}
$$

例3 求解方程

$$
\left| \begin{array}{c c c} 1 & 1 & 1 \\ 2 & 3 & x \\ 4 & 9 & x ^ {2} \end{array} \right| = 0.
$$

解 方程左端的三阶行列式

$$
D = 3 x ^ {2} + 4 x + 1 8 - 9 x - 2 x ^ {2} - 1 2 = x ^ {2} - 5 x + 6,
$$

由  $x^{2} - 5x + 6 = 0$  解得  $x = 2$  或  $x = 3$

对角线法则只适用于二阶与三阶行列式，为研究四阶及更高阶行列式，下面先介绍有关全排列的知识，然后引出  $n$  阶行列式的概念.

# § 2 全排列和对换

# 一、排列及其逆序数

把  $n$  个不同的元素排成一列，叫做这  $n$  个元素的全排列（也简称排列）.

$n$  个不同元素的所有排列的种数，通常用  $P_{n}$  表示，可计算如下：

从  $n$  个元素中任取一个放在第一个位置上，有  $n$  种取法；

从剩下的  $n - 1$  个元素中任取一个放在第二个位置上，有  $n - 1$  种取法；

这样继续下去，直到最后只剩下一个元素放在第  $n$  个位置上，只有1种取法.于是

$$
P _ {n} = n \cdot (n - 1) \cdot \dots \cdot 3 \cdot 2 \cdot 1 = n!.
$$

例如用1,2,3三个数字作排列，排列总数  $P_{3} = 3\cdot 2\cdot 1 = 6$  ，它们是

$$
1 2 3, 2 3 1, 3 1 2, 1 3 2, 2 1 3, 3 2 1.
$$

对于  $n$  个不同的元素，先规定各元素之间有一个标准次序（例如  $n$  个不同的自然数，可规定由小到大为标准次序），于是在这  $n$  个元素的任一排列中，当某一对元素的先后次序与标准次序不同时，就说它构成1个逆序.一个排列中所有逆序的总数叫做这个排列的逆序数

逆序数为奇数的排列叫做奇排列，逆序数为偶数的排列叫做偶排列

下面来讨论计算排列的逆序数的方法

不失一般性，不妨设  $n$  个元素为1至  $n$  这  $n$  个自然数，并规定由小到大为标准次序.设  $p_1p_2\dots p_n$  为这  $n$  个自然数的一个排列，考虑元素  $p_i$  （  $i = 1,2,\dots ,n)$  如果比  $p_i$  大的且排在  $p_i$  前面的元素有  $t_i$  个，就说  $p_i$  这个元素的逆序数是  $t_i$  全体元素的逆序数之总和

$$
t = t _ {1} + t _ {2} + \dots + t _ {n} = \sum_ {i = 1} ^ {n} t _ {i}
$$

即是这个排列的逆序数.

例4 求排列32514的逆序数

解 在排列32514中：

3排在首位，逆序数  $t_1 = 0$

2的前面比2大的数有一个（3），故逆序数  $t_2 = 1$

5 是最大数，逆序数  $t_3 = 0$

1 的前面比 1 大的数有三个 (3、2、5), 故逆序数  $t_{4} = 3$ ;

4的前面比4大的数有一个(5)，故逆序数  $t_5 = 1$  ，于是这个排列的逆序数为

$$
t = \sum_ {i = 1} ^ {5} t _ {i} = 0 + 1 + 0 + 3 + 1 = 5.
$$

# 二、对换

在排列中, 将任意两个元素对调, 其余的元素不动, 这种作出新排列的手续叫做对换. 将相邻两个元素对换, 叫做相邻对换.

定理1 一个排列中的任意两个元素对换，排列改变奇偶性

证仍不妨设元素为从1开始的自然数（从小到大为标准次序).先证相邻对换的情形.

设排列为  $a_1 \cdots a_labb_1 \cdots b_m$ ; 对换  $a$  与  $b$ , 变为  $a_1 \cdots a_lbab_1 \cdots b_m$ . 显然,  $a_1, \cdots, a_l; b_1, \cdots, b_m$  这些元素的逆序数经过对换并不改变, 而  $a, b$  两元素的逆序数改变为: 当  $a < b$  时, 经对换后  $a$  的逆序数增加 1 而  $b$  的逆序数不变; 当  $a > b$  时, 经对换后  $a$  的逆序数不变而  $b$  的逆序数减少 1. 所以排列  $a_1 \cdots a_labb_1 \cdots b_m$  与排列  $a_1 \cdots a_lbab_1 \cdots b_m$  的奇偶性不同.

再证一般对换的情形

设排列为  $a_1 \cdots a_l ab_1 \cdots b_m bc_1 \cdots c_n$ ，把它作  $m$  次相邻对换，变成  $a_1 \cdots a_l abb_1 \cdots b_m c_1 \cdots c_n$ ，再作  $m + 1$  次相邻对换，变成  $a_1 \cdots a_l bb_1 \cdots b_m ac_1 \cdots c_n$ 。总之，经  $2m + 1$  次相邻对换，排列  $a_1 \cdots a_l ab_1 \cdots b_m bc_1 \cdots c_n$  变成排列  $a_1 \cdots a_l bb_1 \cdots b_m ac_1 \cdots c_n$ ，所以这两个排列的奇偶性相反。

推论 奇排列对换成标准排列的对换次数为奇数，偶排列对换成标准排列的对换次数为偶数.

证 由定理1知对换的次数就是排列奇偶性的变化次数，而标准排列是偶排列（逆序数为0），因此知推论成立. 证毕

# § 3  $n$  阶行列式的定义

为了给出  $n$  阶行列式的定义，先来研究三阶行列式的结构. 三阶行列式定义为

$$
\begin{array}{l} \left| \begin{array}{l l l} a _ {1 1} & a _ {1 2} & a _ {1 3} \\ a _ {2 1} & a _ {2 2} & a _ {2 3} \\ a _ {3 1} & a _ {3 2} & a _ {3 3} \end{array} \right| \\ = a _ {1 1} a _ {2 2} a _ {3 3} + a _ {1 2} a _ {2 3} a _ {3 1} + a _ {1 3} a _ {2 1} a _ {3 2} - a _ {1 1} a _ {2 3} a _ {3 2} - a _ {1 2} a _ {2 1} a _ {3 3} - a _ {1 3} a _ {2 2} a _ {3 1}. \tag {6} \\ \end{array}
$$

容易看出：

(i) (6) 式右边的每一项都恰是三个元素的乘积, 这三个元素位于不同的行、不同的列. 因此, (6) 式右端的任一项除正负号外可以写成  $a_{1p_1}a_{2p_2}a_{3p_3}$ . 这里第一个下标(行标)排成标准次序 123, 而第二个下标(列标)排成  $p_1p_2p_3$ , 它是 1, 2, 3 三个数的某个排列. 这样的排列共有 6 种, 对应(6)式右端共含 6 项.

（ii）各项的正负号与列标的排列对照

带正号的三项列标排列是123，231，312；

带负号的三项列标排列是132,213,321.

经计算可知前三个排列都是偶排列，而后三个排列都是奇排列.因此各项所带的正负号可以表示为  $(-1)^{t}$  ，其中  $t$  为列标排列的逆序数

总之，三阶行列式可以写成

$$
\left| \begin{array}{l l l} a _ {1 1} & a _ {1 2} & a _ {1 3} \\ a _ {2 1} & a _ {2 2} & a _ {2 3} \\ a _ {3 1} & a _ {3 2} & a _ {3 3} \end{array} \right| = \sum (- 1) ^ {t} a _ {1 p _ {1}} a _ {2 p _ {2}} a _ {3 p _ {3}},
$$

其中  $t$  为排列  $p_1p_2p_3$  的逆序数，  $\sum$  表示对1,2,3三个数的所有排列  $p_1p_2p_3$  取和

仿此，可以把行列式推广到一般情形

定义2 设有  $n^2$  个数，排成  $n$  行  $n$  列的数表

![](file:///Users/jance/MinerU/线性代数（第六版） (同济大学数学系) (z-library.sk, 1lib.sk, z-lib.sk).pdf-9a8cf768-e6c4-404e-a7ec-592023abdf92/images/93ba75369fca79fe9cde3b003cba2ce758b79c1470c801d1b5153500c1c5d016.jpg)


作出表中位于不同行不同列的  $n$  个数的乘积，并冠以符号  $(-1)^{t}$ ，得到形如

$$
(- 1) ^ {t} a _ {1 p _ {1}} a _ {2 p _ {2}} \dots a _ {n p _ {n}} \tag {7}
$$

的项,其中  $p_1p_2\dots p_n$  为自然数  $1,2,\dots ,n$  的一个排列，  $t$  为这个排列的逆序数.由于这样的排列共有  $n!$  个，因而形如（7）式的项共有  $n!$  项.所有这  $n!$  项的代数和

$$
\sum (- 1) ^ {t} a _ {1 p _ {1}} a _ {2 p _ {2}} \dots a _ {n p _ {n}}
$$

称为  $n$  阶行列式，记作

$$
D = \left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right|,
$$

简记作  $\operatorname{det}(a_{ij})$ ，其中数  $a_{ij}$  为行列式  $D$  的  $(i,j)$  元。

按此定义的二阶、三阶行列式,与§1中用对角线法则定义的二阶、三阶行列式显然是一致的.当n=1时,一阶行列式|a|=a,注意不要与绝对值记号相混淆.

主对角线以下（上）的元素都为0的行列式叫做上（下）三角形行列式；特别，主对角线以下和以上的元素都为0的行列式叫做对角行列式

例5 证明（1）下三角形行列式

$$
D = \left| \begin{array}{c c c c} a _ {1 1} & & & \\ a _ {2 1} & a _ {2 2} & & 0 \\ \vdots & \vdots & \ddots & \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right| = a _ {1 1} a _ {2 2} \dots a _ {n n};
$$

（2）对角行列式

$$
\left| \begin{array}{c c c c} \lambda_ {1} & & & \\ & \lambda_ {2} & & \\ & & \ddots & \\ & & & \lambda_ {n} \end{array} \right| = \lambda_ {1} \lambda_ {2} \dots \lambda_ {n}.
$$

证（1）由于当  $j > i$  时， $a_{ij} = 0$ ，故  $D$  中可能不为0的元素  $a_{ip_i}$ ，其下标应有  $p_i \leqslant i$ ，即  $p_1 \leqslant 1, \dots, p_n \leqslant n$ ，而  $p_1 + \dots + p_n = 1 + \dots + n$ ，因此  $p_1 = 1, \dots, p_n = n$ ，所以  $D$  中可能不为0的项只有一项  $(-1)^t a_{11} a_{22} \dots a_{nn}$ 。此项的符号  $(-1)^t = (-1)^0 = 1$ ，所以

$$
D = a _ {1 1} a _ {2 2} \dots a _ {n n}.
$$

（2）由（1）即得

# § 4 行列式的性质

记

$$
D = \left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right|, D ^ {\mathrm {T}} = \left| \begin{array}{c c c c} a _ {1 1} & a _ {2 1} & \dots & a _ {n 1} \\ a _ {1 2} & a _ {2 2} & \dots & a _ {n 2} \\ \vdots & \vdots & & \vdots \\ a _ {1 n} & a _ {2 n} & \dots & a _ {n n} \end{array} \right|,
$$

行列式  $D^{\mathrm{T}}$  称为行列式  $D$  的转置行列式

# 性质1行列式与它的转置行列式相等

证 记  $D = \operatorname{det}(a_{ij})$  的转置行列式  $D^{\mathrm{T}} = \operatorname{det}(b_{ij})$

即  $D^{\mathrm{T}}$  的  $(i,j)$  元为  $b_{ij}$ ，则  $b_{ij} = a_{ji}$ $(i,j = 1,2,\dots ,n)$ ，按定义

$$
D ^ {\mathrm {T}} = \sum (- 1) ^ {t} b _ {1 p _ {1}} b _ {2 p _ {2}} \dots b _ {n p _ {n}} = \sum (- 1) ^ {t} a _ {p _ {1} 1} a _ {p _ {2} 2} \dots a _ {p _ {n} n}.
$$

下证  $D = D^{\mathrm{T}}$

对于行列式  $D$  的任一项

$$
(- 1) ^ {t} a _ {1 p _ {1}} \dots a _ {i p _ {i}} \dots a _ {j p _ {j}} \dots a _ {n p _ {n}},
$$

其中  $1\dots i\dots j\dots n$  为标准排列，  $t$  为排列  $p_1\dots p_i\dots p_j\dots p_n$  的逆序数，对换元素  $a_{i p_i}$  与  $a_{j p_j}$  成

$$
(- 1) ^ {t} a _ {1 p _ {1}} \dots a _ {j p _ {j}} \dots a _ {i p _ {i}} \dots a _ {n p _ {n}},
$$

这时，这一项的值不变，而行标排列与列标排列同时作了一次相应的对换.设新的行标排列 $1\dots j\dots i\dots n$  的逆序数为  $r$  ，则  $r$  为奇数；设新的列标排列  $p_1\dots p_j\dots p_i\dots p_n$  的逆序数为  $t_1$  ，则

$$
(- 1) ^ {t _ {1}} = - (- 1) ^ {t}.
$$

故

$$
(- 1) ^ {t} = - (- 1) ^ {t _ {1}} = (- 1) ^ {r} (- 1) ^ {t _ {1}} = (- 1) ^ {r + t _ {1}},
$$

于是

$$
(- 1) ^ {t} a _ {1 p _ {1}} \dots a _ {i p _ {i}} \dots a _ {j p _ {j}} \dots a _ {n p _ {n}} = (- 1) ^ {r + t _ {1}} a _ {1 p _ {1}} \dots a _ {j p _ {j}} \dots a _ {i p _ {i}} \dots a _ {n p _ {n}}.
$$

这就表明，对换乘积中两元素的次序，从而行标排列与列标排列同时作了相应的对换，则行标排列与列标排列的逆序数之和并不改变奇偶性。经一次对换是如此，经多次对换当然还是如此。于是，经过若干次对换，使

列标排列  $p_1p_2\dots p_n$  （逆序数为  $t$  ）变为标准排列（逆序数为0）；

行标排列则相应地从标准排列变为某个新的排列，设此新排列为  $q_{1}q_{2}\dots q_{n}$  ，其逆序数为s，则有

$$
(- 1) ^ {t} a _ {1 p _ {1}} a _ {2 p _ {2}} \dots a _ {n p _ {n}} = (- 1) ^ {s} a _ {q _ {1} ^ {1}} a _ {q _ {2} ^ {2}} \dots a _ {q _ {n} ^ {n}}.
$$

又，如果上式左边乘积的第  $i$  个元素  $a_{ip_i}$  为  $a_{ij}$ ，那么它必定是上式右边乘积的第  $j$  个元素，即  $a_{ip_i} = a_{ij} = a_{q_j}$ . 可见排列  $q_1q_2\dots q_n$  由排列  $p_1p_2\dots p_n$  所惟一确定.

综上可知：对于  $D$  中任一项  $(-1)^{t}a_{1p_{1}}a_{2p_{2}}\dots a_{np_{n}}$  ，总有且仅有  $D^{\mathrm{T}}$  中的某一项 $(-1)^{s}a_{q_{1}1}a_{q_{2}2}\dots a_{q_{n}n}$  与之对应并相等；反之，对于  $D^{\mathrm{T}}$  中的任一项  $(-1)^{t}a_{p_{1}1}a_{p_{2}2}\dots a_{p_{n}n}$  ，也总有且仅有  $D$  中的某一项  $(-1)^{s}a_{1q_{1}}a_{2q_{2}}\dots a_{aq_{n}}$  与之对应并相等，于是  $D$  与  $D^{\mathrm{T}}$  中的项可以一一对应并相等，从而  $D = D^{\mathrm{T}}$  证毕

由此性质可知，行列式中的行与列具有同等的地位，行列式的性质凡是对行

成立的对列也同样成立，反之亦然

性质2 对换行列式的两行（列），行列式变号

证 设行列式

$$
D _ {1} = \left| \begin{array}{c c c c} b _ {1 1} & b _ {1 2} & \dots & b _ {1 n} \\ b _ {2 1} & b _ {2 2} & \dots & b _ {2 n} \\ \vdots & \vdots & & \vdots \\ b _ {n 1} & b _ {n 2} & \dots & b _ {n r} \end{array} \right|
$$

是由行列式  $D = \operatorname{det}(a_{ij})$  对换  $i,j$  两行得到的，即当  $k \neq i, j$  时， $b_{kp} = a_{kp}$ ；当  $k = i, j$  时， $b_{ip} = a_{jp}, b_{jp} = a_{jp}$ ，于是

$$
\begin{array}{l} D _ {1} = \sum (- 1) ^ {t} b _ {1 p _ {1}} \dots b _ {i p _ {i}} \dots b _ {j p _ {j}} \dots b _ {n p _ {n}} = \sum (- 1) ^ {t} a _ {1 p _ {1}} \dots a _ {j p _ {i}} \dots a _ {i p _ {j}} \dots a _ {n p _ {n}} \\ = \sum (- 1) ^ {t} a _ {1 p _ {1}} \dots a _ {i p _ {j}} \dots a _ {j p _ {i}} \dots a _ {n p _ {n}}, \\ \end{array}
$$

其中  $1\dots i\dots j\dots n$  为标准排列，  $t$  为排列  $p_1\dots p_i\dots p_j\dots p_n$  的逆序数.设排列  $p_1\dots p_j\dots p_i\dots p_n$  的逆序数为  $t_1$  ，则  $(-1)^{t} = -(-1)^{t_{1}}$  ，故

$$
D _ {1} = - \sum (- 1) ^ {t _ {1}} a _ {1 p _ {1}} \dots a _ {i p _ {j}} \dots a _ {j p _ {i}} \dots a _ {n p _ {n}} = - D.
$$

证毕

以  $r_i$  表示行列式的第  $i$  行，以  $c_{i}$  表示第  $i$  列.对换  $i,j$  两行记作  $r_i\leftrightarrow r_j$  ，对换 $i,j$  两列记作  $c_{i}\leftrightarrow c_{j}$

推论 如果行列式有两行（列）完全相同，则此行列式等于零

证 把这两行对换，有  $D = -D$  ，故  $D = 0$

证毕

性质3行列式的某一行（列）中所有的元素都乘同一数  $k$  ，等于用数  $k$  乘此行列式.

第  $i$  行（或列）乘  $k$  ，记作  $r_i \times k$  （或  $c_i \times k$  ）

推论行列式中某一行(列)的所有元素的公因子可以提到行列式记号的外面第  $i$  行（或列）提出公因子  $k$  ，记作  $r_i\div k$  （或  $c_{i}\div k$  ），有

$$
\left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ \vdots & \vdots & & \vdots \\ k a _ {i 1} & k a _ {i 2} & \dots & k a _ {i n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right| \stackrel {{r _ {i} \div k}} {{=}} k \left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ \vdots & \vdots & & \vdots \\ a _ {i 1} & a _ {i 2} & \dots & a _ {i n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right|.
$$

性质4行列式中如果有两行（列）元素成比例，则此行列式等于零

性质5 若行列式的某一行（列）的元素都是两数之和，例如第  $i$  行的元素都是两数之和：

$$
D = \left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ \vdots & \vdots & & \vdots \\ a _ {i 1} + a _ {i 1} ^ {\prime} & a _ {i 2} + a _ {i 2} ^ {\prime} & \dots & a _ {i n} + a _ {i n} ^ {\prime} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right|,
$$

则  $D$  等于下列两个行列式之和：

$$
D = \left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ \vdots & \vdots & & \vdots \\ a _ {i 1} & a _ {i 2} & \dots & a _ {i n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right| + \left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ \vdots & \vdots & & \vdots \\ a _ {i 1} ^ {\prime} & a _ {i 2} ^ {\prime} & \dots & a _ {i n} ^ {\prime} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right|.
$$

性质6 把行列式的某一行（列）的各元素乘同一数然后加到另一行（列）对应的元素上去，行列式不变.

例如以数  $k$  乘第  $i$  行加到第  $j$  行上（记作  $r_j + kr_i$ ），有

$$
\left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ \vdots & \vdots & & \vdots \\ a _ {i 1} & a _ {i 2} & \dots & a _ {i n} \\ \vdots & \vdots & & \vdots \\ a _ {j 1} & a _ {j 2} & \dots & a _ {j n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right| \stackrel {{r _ {j} + k r _ {i}}} {{=}} \left| \begin{array}{l l l l} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ \vdots & \vdots & & \vdots \\ a _ {i 1} & a _ {i 2} & \dots & a _ {i n} \\ \vdots & \vdots & & \vdots \\ a _ {j 1} + k a _ {i 1} & a _ {j 2} + k a _ {i 2} & \dots & a _ {j n} + k a _ {i n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right| (i \neq j).
$$

（以数  $k$  乘第  $i$  列加到第  $j$  列上，记作  $c_{j} + kc_{i}$ ）

以上诸性质请读者证明之

上述性质5表明：当某一行（或列）的元素为两数之和时，行列式关于该行（或列）可分解为两个行列式.若  $n$  阶行列式每个元素都表示成两数之和，则它可分解成  $2^{n}$  个行列式.例如二阶行列式

$$
\begin{array}{l} \left| \begin{array}{l l} a + x & b - y \\ c + z & d + w \end{array} \right| = \left| \begin{array}{l l} a & b + y \\ c & d + w \end{array} \right| + \left| \begin{array}{l l} x & b + y \\ z & d + w \end{array} \right| \\ = \left| \begin{array}{l l} a & b \\ c & d \end{array} \right| + \left| \begin{array}{l l} a & y \\ c & w \end{array} \right| + \left| \begin{array}{l l} x & b \\ z & d \end{array} \right| + \left| \begin{array}{l l} x & y \\ z & w \end{array} \right|. \\ \end{array}
$$

性质2,3,6介绍了行列式关于行和关于列的三种运算，即  $r_i \leftrightarrow r_j, r_i \times k, r_i + kr_j$  和  $c_i \leftrightarrow c_j, c_i \times k, c_i + kc_j$  ，利用这些运算可简化行列式的计算，特别是利用运算  $r_i + kr_j$  （或  $c_i + kc_j$  ）可以把行列式中许多元素化为0. 计算行列式常用的一种方法就是利

用运算  $r_i + kr_j$  把行列式化为上三角形行列式，从而算得行列式的值.请看以下几个例题

例6 计算  $n$  阶行列式

$$
D = \left| \begin{array}{c c c c} & & & a _ {1 n} \\ 0 & & a _ {2, n - 1} & a _ {2 n} \\ & \ddots & \vdots & \vdots \\ a _ {n 1} & \dots & a _ {n, n - 1} & a _ {n n} \end{array} \right|; \quad (2) \left| \begin{array}{c c c c} & & & \lambda_ {1} \\ & & \lambda_ {2} \\ & \ddots & \\ \lambda_ {n} & & \\ \end{array} \right|.
$$

解（1）应注意  $D$  不是上（下）三角形行列式，但可以通过行的对换化为上三角形行列式.先把  $D$  的第  $n$  行依次与第  $n - 1$  行……第一行对换（共  $n - 1$  次对换），得行列式  $D_{1}$  .由性质  $2,D_{1} = (-1)^{n - 1}D$  ，或  $D = (-1)^{n - 1}D_{1}$  ，这里

$$
D _ {1} = \left| \begin{array}{c c c c c} a _ {n 1} & a _ {n 2} & \dots & a _ {n, n - 1} & a _ {n n} \\ 0 & 0 & \dots & 0 & a _ {1 n} \\ \vdots & \vdots & & \vdots & \vdots \\ 0 & a _ {n - 1, 2} & \dots & a _ {n - 1, n - 1} & a _ {n - 1, n} \end{array} \right|,
$$

再把  $D_{1}$  的第  $n$  行依次与第  $n - 1$  行……第二行对换（共  $n - 2$  次对换），得一新的行列式……循此， $D$  经过共

$$
(n - 1) + (n - 2) + \dots + 1 = \frac {1}{2} n (n - 1)
$$

次行的对换成为上三角形行列式

$$
\left| \begin{array}{c c c c} a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \\ & a _ {n - 1, 2} & \dots & a _ {n - 1, n} \\ & & \ddots & \vdots \\ & 0 & & a _ {1 n} \end{array} \right|,
$$

于是  $D = (-1)^{n - 1}D_{1} = \dots = (-1)^{\frac{1}{2} n(n - 1)}a_{1n}a_{2,n - 1}\dots a_{n1};$

（2）由（1）得

$$
\left| \begin{array}{c c c} & & \lambda_ {1} \\ & \lambda_ {2} \\ \vdots & & \\ \lambda_ {n} & & \end{array} \right| = (- 1) ^ {\frac {n (n - 1)}{2}} \lambda_ {1} \lambda_ {2} \dots \lambda_ {n}.
$$

例7 计算

$$
D = \left| \begin{array}{r r r r} 3 & 1 & - 1 & 2 \\ - 5 & 1 & 3 & - 4 \\ 2 & 0 & 1 & - 1 \\ 1 & - 5 & 3 & - 3 \end{array} \right|.
$$

解

$$
\begin{array}{l} D \xlongequal {c _ {1} \leftrightarrow c _ {2}} - \left| \begin{array}{r r r r} 1 & 3 & - 1 & 2 \\ 1 & - 5 & 3 & - 4 \\ 0 & 2 & 1 & - 1 \\ - 5 & 1 & 3 & - 3 \end{array} \right| \xlongequal {r _ {2} - r _ {1}} - \left| \begin{array}{r r r r} 1 & 3 & - 1 & 2 \\ 0 & - 8 & 4 & - 6 \\ 0 & 2 & 1 & - 1 \\ 0 & 1 6 & - 2 & 7 \end{array} \right| \\ \underline {{\underline {{r _ {2} \leftrightarrow r _ {3}}}}} \left| \begin{array}{c c c c} 1 & 3 & - 1 & 2 \\ 0 & 2 & 1 & - 1 \\ 0 & - 8 & 4 & - 6 \\ 0 & 1 6 & - 2 & 7 \end{array} \right| \underline {{\underline {{r _ {3} + 4 r _ {2}}}}} \left| \begin{array}{c c c c} 1 & 3 & - 1 & 2 \\ 0 & 2 & 1 & - 1 \\ 0 & 0 & 8 & - 1 0 \\ 0 & 0 & - 1 0 & 1 5 \end{array} \right| \\ \frac {r _ {3} \div 2}{r _ {4} \div 5} 1 0 \left| \begin{array}{l l l l} 1 & 3 & - 1 & 2 \\ 0 & 2 & 1 & - 1 \\ 0 & 0 & 4 & - 5 \\ 0 & 0 & - 2 & 3 \end{array} \right| \xlongequal {r _ {4} + \frac {1}{2} r _ {3}} 1 0 \left| \begin{array}{l l l l} 1 & 3 & - 1 & 2 \\ 0 & 2 & 1 & - 1 \\ 0 & 0 & 4 & - 5 \\ 0 & 0 & 0 & \frac {1}{2} \end{array} \right| = 1 0 \times 4 = 4 0. \\ \end{array}
$$

在上述解法中，先用了运算  $c_{1} \leftrightarrow c_{2}$ ，其目的是把  $a_{11}$  换成 1，从而利用运算  $r_{i} - a_{i1} r_{1}$ ，即可把  $a_{i1} (i = 2,3,4)$  变为 0。如果不先作  $c_{1} \leftrightarrow c_{2}$ ，则由于原式中  $a_{11} = 3$ ，需用运算  $r_{i} - \frac{a_{i1}}{3} r_{1}$  把  $a_{i1}$  变为 0，这样计算时就比较麻烦。第二步把  $r_{2} - r_{1}$  和  $r_{4} + 5 r_{1}$  写在一起，这是两次运算，并把第一次运算结果的书写省略了。

例8 计算

$$
D = \left| \begin{array}{l l l l} 3 & 1 & 1 & 1 \\ 1 & 3 & 1 & 1 \\ 1 & 1 & 3 & 1 \\ 1 & 1 & 1 & 3 \end{array} \right|.
$$

解这个行列式的特点是各列4个数之和都是6.今把第2，3，4行同时加到第1行，提出公因子6，然后各行减去第一行：

$$
D \xlongequal {r _ {1} + r _ {2} + r _ {3} + r _ {4}} \left| \begin{array}{l l l l} 6 & 6 & 6 & 6 \\ 1 & 3 & 1 & 1 \\ 1 & 1 & 3 & 1 \\ 1 & 1 & 1 & 3 \end{array} \right| \xlongequal {r _ {1} \div 6} 6 \left| \begin{array}{l l l l} 1 & 1 & 1 & 1 \\ 1 & 3 & 1 & 1 \\ 1 & 1 & 3 & 1 \\ 1 & 1 & 1 & 3 \end{array} \right|
$$

$$
\frac {r _ {2} - r _ {1}}{r _ {3} - r _ {1}} 6 \left| \begin{array}{l l l l} 1 & 1 & 1 & 1 \\ 0 & 2 & 0 & 0 \\ 0 & 0 & 2 & 0 \\ 0 & 0 & 0 & 2 \end{array} \right| = 4 8.
$$

例9 计算

$$
D = \left| \begin{array}{c c c c} a & b & c & d \\ a & a + b & a + b + c & a + b + c + d \\ a & 2 a + b & 3 a + 2 b + c & 4 a + 3 b + 2 c + d \\ a & 3 a + b & 6 a + 3 b + c & 1 0 a + 6 b + 3 c + d \end{array} \right|.
$$

解 从第4行开始，后行减前行，

$$
\begin{array}{l} D \frac {r _ {4} - r _ {3}}{r _ {2} - r _ {1}} \left| \begin{array}{c c c c c c c c c} a & b & c & d & \\ 0 & a & a + b & a + b + c & \frac {r _ {4} - r _ {3}}{r _ {3} - r _ {2}} & 0 & a & a + b & a + b + c \\ 0 & a & 2 a + b & 3 a + 2 b + c & 0 & 0 & a & 2 a + b \\ 0 & a & 3 a + b & 6 a + 3 b + c & 0 & 0 & a & 3 a + b \end{array} \right| \\ \underline {{\underline {{r _ {4} - r _ {3}}}}} \left| \begin{array}{c c c c} a & b & c & d \\ 0 & a & a + b & a + b + c \\ 0 & 0 & a & 2 a + b \\ 0 & 0 & 0 & a \end{array} \right| = a ^ {4}. \\ \end{array}
$$

上述诸例中都用到把几个运算写在一起的省略写法，这里要注意各个运算的次序一般不能颠倒，这是由于后一次运算是作用在前一次运算结果上的缘故。例如

$$
\left| \begin{array}{l l} a & b \\ c & d \end{array} \right| \frac {r _ {1} + r _ {2}}{=} \left| \begin{array}{l l} a + c & b + d \\ c & d \end{array} \right| \frac {r _ {2} - r _ {1}}{=} \left| \begin{array}{l l} a + c & b + d \\ - a & - b \end{array} \right|,
$$

$$
\left| \begin{array}{l l} a & b \\ c & d \end{array} \right| \frac {r _ {2} - r _ {1}}{\text {二}} \left| \begin{array}{l l} a & b \\ c - a & d - b \end{array} \right| \frac {r _ {1} + r _ {2}}{\text {二}} \left| \begin{array}{l l} c & d \\ c - a & d - b \end{array} \right|,
$$

可见两次运算当次序不同时所得结果不同. 忽视后一次运算是作用在前一次运算的结果上, 就会出错, 例如

$$
\left| \begin{array}{l l} a & b \\ c & d \end{array} \right| \frac {r _ {1} + r _ {2}}{r _ {2} - r _ {1}} \left| \begin{array}{l l} a + c & b + d \\ c - a & d - b \end{array} \right|,
$$

这样的运算是错误的，出错的原因在于第二次运算找错了对象.

此外还要注意运算  $r_i + r_j$  与  $r_j + r_i$  的区别， $r_i + kr_j$  是约定的行列式运算记号，不能写作  $kr_j + r_i$ （这里不能套用加法的交换律）.

上述诸例都是利用运算  $r_i + kr_j$  把行列式化为上三角形行列式，用归纳法不难证明（这里不证）任何  $n$  阶行列式总能利用运算  $r_i + kr_j$  化为上三角形行列式，

或化为下三角形行列式（这时要先把  $a_{1n},\dots ,a_{n - 1,n}$  化为0).类似地，利用列运算 $c_{i} + kc_{j}$  ，也可把行列式化为上三角形行列式或下三角形行列式

例10 设

$$
D = \left| \begin{array}{c c c c c c} a _ {1 1} & \dots & a _ {1 k} & & \\ \vdots & & \vdots & & 0 \\ a _ {k 1} & \dots & a _ {k k} & & \\ c _ {1 1} & \dots & c _ {1 k} & b _ {1 1} & \dots & b _ {1 n} \\ \vdots & & \vdots & \vdots & & \vdots \\ c _ {n 1} & \dots & c _ {n k} & b _ {n 1} & \dots & b _ {n n} \end{array} \right|,
$$

$$
D _ {1} = \det  \left(a _ {i j}\right) = \left| \begin{array}{c c c} a _ {1 1} & \dots & a _ {1 k} \\ \vdots & & \vdots \\ a _ {k 1} & \dots & a _ {k k} \end{array} \right|, D _ {2} = \det  \left(b _ {i j}\right) = \left| \begin{array}{c c c} b _ {1 1} & \dots & b _ {1 n} \\ \vdots & & \vdots \\ b _ {n 1} & \dots & b _ {n n} \end{array} \right|,
$$

证明：  $D = D_{1}D_{2}$

证 对  $D_{1}$  作运算  $r_i + \lambda r_j$  ，把  $D_{1}$  化为下三角形行列式，设为

$$
D _ {1} = \left| \begin{array}{c c c} p _ {1 1} & & 0 \\ \vdots & \ddots & \\ p _ {k 1} & \dots & p _ {k k} \end{array} \right| = p _ {1 1} \dots p _ {k k},
$$

对  $D_{2}$  作运算  $c_{i} + \lambda c_{j}$ ，把  $D_{2}$  化为下三角形行列式，设为

$$
D _ {2} = \left| \begin{array}{c c c} q _ {1 1} & & 0 \\ \vdots & \ddots & \\ q _ {n 1} & \dots & q _ {n n} \end{array} \right| = q _ {1 1} \dots q _ {n n}.
$$

于是，对  $D$  的前  $k$  行作运算  $r_i + \lambda r_j$  ，再对后  $n$  列作运算  $c_{i} + \lambda c_{j}$  ，把  $D$  化为下三角形行列式

$$
D = \left| \begin{array}{c c c c c} p _ {1 1} & & & & \\ \vdots & \ddots & & 0 & \\ p _ {k 1} & \dots & p _ {k k} & & \\ c _ {1 1} & \dots & c _ {1 k} & q _ {1 1} & \\ \vdots & & \vdots & \vdots & \ddots \\ c _ {n 1} & \dots & c _ {n k} & q _ {n 1} & \dots & q _ {n n} \end{array} \right|,
$$

故

$$
D = p _ {1 1} \dots p _ {k s} q _ {1 1} \dots q _ {n n} = D _ {1} D _ {2}.
$$

例11 计算  $2n$  阶行列式

$$
D _ {2 n} = \underbrace {\left| \begin{array}{c c c c c c} a & & & & & b \\ & \ddots & & & \ddots \\ & & a & b & & \\ & & c & d & & \\ & \ddots & & & \ddots \\ c & & & & & d \end{array} \right|},
$$

其中未写出的元素为0.

解 把  $D_{2n}$  中的第  $2n$  行依次与第  $2n - 1$  行……第2行对换（作  $2n - 2$  次相邻两行的对换），再把第  $2n$  列依次与第  $2n - 1$  列……第2列对换，得

$$
D _ {2 n} = (- 1) ^ {2 (2 n - 2)} \left| \begin{array}{c c c c c c c c c} a & b & 0 & & \dots & & & 0 \\ c & d & 0 & & \dots & & & 0 \\ 0 & 0 & a & & & & & b \\ & & & \ddots & & & \ddots & \\ \vdots & \vdots & & & a & b & \\ & & & & c & d & \\ & & & \ddots & & \ddots & \\ 0 & 0 & c & & & & d \\ \hline & & & \end{array} \right|,
$$

根据例10的结果，有

$$
D _ {2 n} = D _ {2} D _ {2 (n - 1)} = (a d - b c) D _ {2 (n - 1)}.
$$

以此作递推公式，即得

$$
D _ {2 n} = \left(a d - b c\right) ^ {2} D _ {2 (n - 2)} = \dots = \left(a d - b c\right) ^ {n - 1} D _ {2} = \left(a d - b c\right) ^ {n}.
$$

# § 5 行列式按行(列)展开

一般说来，低阶行列式的计算比高阶行列式的计算要简便，于是，我们自然地考虑用低阶行列式来表示高阶行列式的问题。为此，先引进余子式和代数余子式的概念。

在  $n$  阶行列式中，把  $(i,j)$  元  $a_{ij}$  所在的第  $i$  行和第  $j$  列划去后，留下来的  $n - 1$  阶行列式叫做  $(i,j)$  元  $a_{ij}$  的余子式，记作  $M_{ij}$ ；记

$$
A _ {i j} = (- 1) ^ {i + j} M _ {i j},
$$

$A_{ij}$  叫做  $(i,j)$  元  $a_{ij}$  的代数余子式

例如四阶行列式

$$
D = \left| \begin{array}{l l l l} a _ {1 1} & a _ {1 2} & a _ {1 3} & a _ {1 4} \\ a _ {2 1} & a _ {2 2} & a _ {2 3} & a _ {2 4} \\ a _ {3 1} & a _ {3 2} & a _ {3 3} & a _ {3 4} \\ a _ {4 1} & a _ {4 2} & a _ {4 3} & a _ {4 4} \end{array} \right|
$$

中（3，2）元  $a_{32}$  的余子式和代数余子式分别为

$$
M _ {3 2} = \left| \begin{array}{c c c} a _ {1 1} & a _ {1 3} & a _ {1 4} \\ a _ {2 1} & a _ {2 3} & a _ {2 4} \\ a _ {4 1} & a _ {4 3} & a _ {4 4} \end{array} \right|,
$$

$$
A _ {3 2} = (- 1) ^ {3 + 2} M _ {3 2} = - M _ {3 2}.
$$

引理 一个  $n$  阶行列式，如果其中第  $i$  行所有元素除  $(i,j)$  元  $a_{ij}$  外都为零，那么这行列式等于  $a_{ij}$  与它的代数余子式的乘积，即

$$
D = a _ {i j} A _ {i j}.
$$

证 先证  $(i,j) = (1,1)$  的情形，此时

$$
D = \left| \begin{array}{c c c c} a _ {1 1} & 0 & \dots & 0 \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right|,
$$

这是例10中当  $k = 1$  时的特殊情形，按例10的结论，即有

$$
D = a _ {1 1} M _ {1 1},
$$

又

$$
A _ {1 1} = (- 1) ^ {1 + 1} M _ {1 1} = M _ {1 1},
$$

从而

$$
D = a _ {1 1} A _ {1 1}.
$$

再证一般情形，此时

$$
D = \left| \begin{array}{c c c c c} a _ {1 1} & \dots & a _ {1 j} & \dots & a _ {1 n} \\ \vdots & & \vdots & & \vdots \\ 0 & \dots & a _ {i j} & \dots & 0 \\ \vdots & & \vdots & & \vdots \\ a _ {n 1} & \dots & a _ {n j} & \dots & a _ {n n} \end{array} \right|.
$$

为了利用前面的结果，把  $D$  的行列作如下调换：把  $D$  的第  $i$  行依次与第  $i - 1$  行、第  $i - 2$  行……第1行对换，这样数  $a_{ij}$  就换成  $(1,j)$  元，对换的次数为  $i - 1$ .

再把第  $j$  列依次与第  $j - 1$  列、第  $j - 2$  列……第1列对换，这样数  $a_{ij}$  就换成(1,1)元，对换的次数为  $j - 1$ .总之，经  $i + j - 2$  次对换，把数  $a_{ij}$  换成(1,1)元，所得的行列式  $D_{1} = (-1)^{i + j - 2}D = (-1)^{i + j}D$  ，而  $D_{1}$  中(1,1)元的余子式就是  $D$  中  $(i,j)$  元的余子式  $M_{ij}$

由于  $D_{1}$  的(1,1)元为  $a_{ij}$ , 第1行其余元素都为0, 利用前面的结果, 有

$$
D _ {1} = a _ {i j} M _ {i j},
$$

于是

$$
D = (- 1) ^ {i + j} D _ {1} = (- 1) ^ {i + j} a _ {i j} M _ {i j} = a _ {i j} A _ {i j}.
$$

定理2行列式等于它的任一行（列）的各元素与其对应的代数余子式乘积之和，即

$$
D = a _ {i 1} A _ {i 1} + a _ {i 2} A _ {i 2} + \dots + a _ {i n} A _ {i n} \quad (i = 1, 2, \dots , n)
$$

或

$$
D = a _ {1 j} A _ {1 j} + a _ {2 j} A _ {2 j} + \dots + a _ {n j} A _ {n j} \quad (j = 1, 2, \dots , n).
$$

证

$$
\begin{array}{l} D = \left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ \vdots & \vdots & & \vdots \\ a _ {i 1} + 0 + \dots + 0 & 0 + a _ {i 2} + \dots + 0 & \dots & 0 + \dots + 0 + a _ {i n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right| \\ = \left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ \vdots & \vdots & & \vdots \\ a _ {i 1} & 0 & \dots & 0 \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right| + \left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ \vdots & \vdots & & \vdots \\ 0 & a _ {i 2} & \dots & 0 \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right| + \dots + \left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ \vdots & \vdots & & \vdots \\ 0 & 0 & \dots & a _ {i n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right|, \\ \end{array}
$$

根据引理，即得

$$
D = a _ {i 1} A _ {i 1} + a _ {i 2} A _ {i 2} + \dots + a _ {i n} A _ {i n} \quad (i = 1, 2, \dots , n).
$$

类似地，若按列证明，可得

$$
D = a _ {1 j} A _ {1 j} + a _ {2 j} A _ {2 j} + \dots + a _ {n j} A _ {n j} \quad (j = 1, 2, \dots , n).
$$

这个定理叫做行列式按行（列）展开法则. 利用这一法则并结合行列式的性质，可以简化行列式的计算.

例7（续）用行列式按行（列）展开法则计算例7中的行列式

$$
D = \left| \begin{array}{r r r r} 3 & 1 & - 1 & 2 \\ - 5 & 1 & 3 & - 4 \\ 2 & 0 & 1 & - 1 \\ 1 & - 5 & 3 & - 3 \end{array} \right|.
$$

解保留  $a_{33}$  ，把第3行其余元素变为0，然后按第3行展开，

$$
\begin{array}{l} D \frac {c _ {1} - 2 c _ {3}}{c _ {4} + c _ {3}} \left| \begin{array}{r r r r} 5 & 1 & - 1 & 1 \\ - 1 1 & 1 & 3 & - 1 \\ 0 & 0 & 1 & 0 \\ - 5 & - 5 & 3 & 0 \end{array} \right| \\ = (- 1) ^ {3 + 3} \left| \begin{array}{c c c} 5 & 1 & 1 \\ - 1 1 & 1 & - 1 \\ - 5 & - 5 & 0 \end{array} \right| \xlongequal {r _ {2} + r _ {1}} \left| \begin{array}{c c c} 5 & 1 & 1 \\ - 6 & 2 & 0 \\ - 5 & - 5 & 0 \end{array} \right| \\ = (- 1) ^ {1 + 3} \left| \begin{array}{l l} - 6 & 2 \\ - 5 & - 5 \end{array} \right| \frac {c _ {1} - c _ {2}}{} \left| \begin{array}{l l} - 8 & 2 \\ 0 & - 5 \end{array} \right| = 4 0. \\ \end{array}
$$

例12 证明范德蒙德(Vandermonde)行列式

$$
D _ {n} = \left| \begin{array}{c c c c} 1 & 1 & \dots & 1 \\ x _ {1} & x _ {2} & \dots & x _ {n} \\ x _ {1} ^ {2} & x _ {2} ^ {2} & \dots & x _ {n} ^ {2} \\ \vdots & \vdots & & \vdots \\ x _ {1} ^ {n - 1} & x _ {2} ^ {n - 1} & \dots & x _ {n} ^ {n - 1} \end{array} \right| = \prod_ {n \geqslant i > j \geqslant 1} \left(x _ {i} - x _ {j}\right), \tag {8}
$$

其中记号“  $\Pi$  ”表示全体同类因子的乘积

证 用数学归纳法.因为

$$
D _ {2} = \left| \begin{array}{l l} 1 & 1 \\ x _ {1} & x _ {2} \end{array} \right| = x _ {2} - x _ {1} = \prod_ {2 \geqslant i > j \geqslant 1} \left(x _ {i} - x _ {j}\right),
$$

所以当  $n = 2$  时(8)式成立. 现在假设(8)式对于  $n - 1$  阶范德蒙德行列式成立, 要证(8)式对  $n$  阶范德蒙德行列式也成立.

为此，设法把  $D_{n}$  降阶：从第  $n$  行开始，后行减去前行的  $x_{1}$  倍，有

$$
D _ {n} = \left| \begin{array}{c c c c c} 1 & 1 & 1 & \dots & 1 \\ 0 & x _ {2} - x _ {1} & x _ {3} - x _ {1} & \dots & x _ {n} - x _ {1} \\ 0 & x _ {2} (x _ {2} - x _ {1}) & x _ {3} (x _ {3} - x _ {1}) & \dots & x _ {n} (x _ {n} - x _ {1}) \\ \vdots & \vdots & \vdots & & \vdots \\ 0 & x _ {2} ^ {n - 2} (x _ {2} - x _ {1}) & x _ {3} ^ {n - 2} (x _ {3} - x _ {1}) & \dots & x _ {n} ^ {n - 2} (x _ {n} - x _ {1}) \end{array} \right|,
$$

按第1列展开，并把每列的公因子  $(x_{i} - x_{1})$  提出，就有

$$
D _ {n} = \left(x _ {2} - x _ {1}\right) \left(x _ {3} - x _ {1}\right) \dots \left(x _ {n} - x _ {1}\right) \left| \begin{array}{c c c c} 1 & 1 & \dots & 1 \\ x _ {2} & x _ {3} & \dots & x _ {n} \\ \vdots & \vdots & & \vdots \\ x _ {2} ^ {n - 2} & x _ {3} ^ {n - 2} & \dots & x _ {n} ^ {n - 2} \end{array} \right|,
$$

上式右端的行列式是  $n - 1$  阶范德蒙德行列式，按归纳法假设，它等于所有  $(x_{i} - x_{j})$  因子的乘积，其中  $n\geqslant i > j\geqslant 2.$  故

$$
\begin{array}{l} D _ {n} = \left(x _ {2} - x _ {1}\right) \left(x _ {3} - x _ {1}\right) \dots \left(x _ {n} - x _ {1}\right) \prod_ {n \geqslant i > j \geqslant 2} \left(x _ {i} - x _ {j}\right) \\ = \prod_ {n \geqslant i > j \geqslant 1} \left(x _ {i} - x _ {j}\right). \quad \text {证 毕} \\ \end{array}
$$

例11和例12都是计算  $n$  阶行列式. 计算  $n$  阶行列式, 常要使用数学归纳法, 不过在比较简单的情形(如例11), 可省略归纳法的叙述格式, 但归纳法的主要步骤是不可能省略的. 这主要步骤是: 导出递推公式(例11中导出  $D_{2n} = (ad - bc)D_{2(n-1)}$  )及检验  $n = 1$  时结论成立(例11中最后用到  $D_2 = ad - bc$ ).

下面来推导行列式的另一重要性质，并将它作为定理2的推论

设有  $n$  阶行列式  $D = \operatorname{det}(a_{ij})$ ，我们已得到它的按第  $j$  行展开式

$$
D = a _ {j 1} A _ {j 1} + a _ {j 2} A _ {j 2} + \dots + a _ {j n} A _ {j n}.
$$

因诸  $A_{jk}$ $(k = 1,2,\dots ,n)$  都是先划去了  $D$  中第  $j$  行再经计算而得，所以当第  $j$  行元素依次取为  $b_{1},b_{2},\dots ,b_{n}$  时就有

$$
D _ {j} = \left| \begin{array}{c c c} a _ {1 1} & \dots & a _ {1 n} \\ \vdots & & \vdots \\ a _ {j - 1, 1} & \dots & a _ {j - 1, n} \\ b _ {1} & \dots & b _ {n} \\ a _ {j + 1, 1} & \dots & a _ {j + 1, n} \\ \vdots & & \vdots \\ a _ {n 1} & \dots & a _ {n n} \end{array} \right| = b _ {1} A _ {j 1} + b _ {2} A _ {j 2} + \dots + b _ {n} A _ {j n}. \tag {9}
$$

这里  $D_{j}$  表示除第  $j$  行外其余各行均与  $D$  相同的行列式

特别，当  $b_{1}, b_{2}, \dots, b_{n}$  依次取为  $D = \operatorname{det}(a_{ij})$  的第  $i$  行  $(i \neq j)$  各元素时，上式仍成立.但此时因  $D_{j}$  中第  $j$  行与第  $i$  行两行相同，故  $D_{j} = 0$  ，从而有

$$
a _ {i 1} A _ {j 1} + a _ {i 2} A _ {j 2} + \dots + a _ {i n} A _ {j n} = 0 (i \neq j).
$$

对列作相仿的讨论可知

$$
\left| \begin{array}{c c c c c c c} a _ {1 1} & \dots & a _ {1, j - 1} & b _ {1} & a _ {1, j + 1} & \dots & a _ {1 n} \\ \vdots & & \vdots & \vdots & \vdots & & \vdots \\ a _ {n 1} & \dots & a _ {n, j - 1} & b _ {n} & a _ {n, j + 1} & \dots & a _ {n n} \end{array} \right| = b _ {1} A _ {1 j} + b _ {2} A _ {2 j} + \dots + b _ {n} A _ {n j}. \tag {10}
$$

特别有

$$
a _ {1 i} A _ {1 j} + a _ {2 i} A _ {2 j} + \dots + a _ {n i} A _ {n j} = 0 (i \neq j).
$$

这样得到了下述推论

推论行列式某一行（列）的元素与另一行（列）的对应元素的代数余子式乘积之和等于零.即

$$
a _ {i 1} A _ {j 1} + a _ {i 2} A _ {j 2} + \dots + a _ {i n} A _ {j n} = 0, i \neq j
$$

或

$$
a _ {1 i} A _ {1 j} + a _ {2 i} A _ {2 j} + \dots + a _ {n i} A _ {n j} = 0, i \neq j.
$$

综合定理2及其推论，有关于代数余子式的重要性质：

$$
\sum_ {k = 1} ^ {n} a _ {k i} A _ {k j} = \left\{ \begin{array}{l l} D, & \text {当} i = j, \\ 0, & \text {当} i \neq j \end{array} \right.
$$

或

$$
\sum_ {k = 1} ^ {n} a _ {i k} A _ {j k} = \left\{ \begin{array}{l l} D, & \text {当} i = j, \\ 0, & \text {当} i \neq j. \end{array} \right.
$$

例13 设

$$
D = \left| \begin{array}{r r r r} 3 & - 5 & 2 & 1 \\ 1 & 1 & 0 & - 5 \\ - 1 & 3 & 1 & 3 \\ 2 & - 4 & - 1 & - 3 \end{array} \right|,
$$

$D$  的  $(i,j)$  元的余子式和代数余子式依次记作  $M_{ij}$  和  $A_{ij}$ ，求

$$
A _ {1 1} + A _ {1 2} + A _ {1 3} + A _ {1 4} \text {及} M _ {1 1} + M _ {2 1} + M _ {3 1} + M _ {4 1}.
$$

解 按(9)式可知  $A_{11} + A_{12} + A_{13} + A_{14}$  等于用1,1,1,1代替  $D$  的第1行所得的行列式，即

$$
\begin{array}{l} A _ {1 1} + A _ {1 2} + A _ {1 3} + A _ {1 4} \\ = \left| \begin{array}{c c c c} 1 & 1 & 1 & 1 \\ 1 & 1 & 0 & - 5 \\ - 1 & 3 & 1 & 3 \\ 2 & - 4 & - 1 & - 3 \end{array} \right| \frac {r _ {4} + r _ {3}}{r _ {3} - r _ {1}} \left| \begin{array}{c c c c} 1 & 1 & 1 & 1 \\ 1 & 1 & 0 & - 5 \\ - 2 & 2 & 0 & 2 \\ 1 & - 1 & 0 & 0 \end{array} \right| \\ = \left| \begin{array}{c c c} 1 & 1 & - 5 \\ - 2 & 2 & 2 \\ 1 & - 1 & 0 \end{array} \right| \stackrel {c _ {2} + c _ {1}} {=} \left| \begin{array}{c c c} 1 & 2 & - 5 \\ - 2 & 0 & 2 \\ 1 & 0 & 0 \end{array} \right| = \left| \begin{array}{c c} 2 & - 5 \\ 0 & 2 \end{array} \right| = 4. \\ \end{array}
$$

按（10）式可知

$$
M _ {1 1} + M _ {2 1} + M _ {3 1} + M _ {4 1} = A _ {1 1} - A _ {2 1} + A _ {3 1} - A _ {4 1}
$$

$$
\begin{array}{l} = \left| \begin{array}{r r r r} 1 & - 5 & 2 & 1 \\ - 1 & 1 & 0 & - 5 \\ 1 & 3 & 1 & 3 \\ - 1 & - 4 & - 1 & - 3 \end{array} \right| \stackrel {r _ {4} + r _ {3}} {=} \left| \begin{array}{r r r r} 1 & - 5 & 2 & 1 \\ - 1 & 1 & 0 & - 5 \\ 1 & 3 & 1 & 3 \\ 0 & - 1 & 0 & 0 \end{array} \right| \\ = (- 1) \left| \begin{array}{c c c} 1 & 2 & 1 \\ - 1 & 0 & - 5 \\ 1 & 1 & 3 \end{array} \right| \xlongequal {r _ {1} - 2 r _ {3}} - \left| \begin{array}{c c c} - 1 & 0 & - 5 \\ - 1 & 0 & - 5 \\ 1 & 1 & 3 \end{array} \right| = 0. \\ \end{array}
$$

# 习题一

1. 利用对角线法则计算下列三阶行列式：

2 0 1 (1) 1 -4 -1 -1 8 3

(2)  $\left| \begin{array}{lll}a & b & c\\ b & c & a\\ c & a & b \end{array} \right|$

(3)  $\left| \begin{array}{lll}1 & 1 & 1\\ a & b & c\\ a^2 & b^2 & c^2 \end{array} \right|$

(4)  $\left| \begin{array}{ccc}x & y & x + y\\ y & x + y & x\\ x + y & x & y \end{array} \right|.$

2. 按自然数从小到大为标准次序，求下列各排列的逆序数：

（1）1234；

(2) 4132;

(3) 3421;

(4) 2413;

（5）  $13\dots (2n - 1)24\dots (2n)$

(6)  $13 \cdots (2n - 1)(2n)(2n - 2) \cdots 2.$

3. 写出四阶行列式中含有因子  $a_{11}a_{23}$  的项

4. 计算下列各行列式：

4 1 2 4 1 2 0 2 10 5 2 0 0 1 1 7

(2)  $\left| \begin{array}{rrrr}2 & 1 & 4 & 1\\ 3 & -1 & 2 & 1\\ 1 & 2 & 3 & 2\\ 5 & 0 & 6 & 2 \end{array} \right|$

(3)  $\left| \begin{array}{ccc} - ab & ac & ae\\ bd & -cd & de\\ bf & cf & -ef \end{array} \right|$

(4)  $\left| \begin{array}{ccc}1 & 1 & 1\\ a & b & c\\ b + c & c + a & a + b \end{array} \right|$

(5)  $\left| \begin{array}{cccc}a & 1 & 0 & 0\\ -1 & b & 1 & 0\\ 0 & -1 & c & 1\\ 0 & 0 & -1 & d \end{array} \right|$

1 2 3 4 (6) 1 3 4 1 4 1 2 1 1 2 3

5. 求解下列方程：

(1)  $\left| \begin{array}{ccc}x + 1 & 2 & -1\\ 2 & x + 1 & 1\\ -1 & 1 & x + 1 \end{array} \right| = 0;$

(2)  $\left| \begin{array}{cccc}1 & 1 & 1 & 1\\ x & a & b & c\\ x^2 & a^2 & b^2 & c^2\\ x^3 & a^3 & b^3 & c^3 \end{array} \right| = 0,$

其中  $a, b, c$  互不相等.

6. 证明：

(1)  $\left| \begin{array}{ccc}a^2 & ab & b^2\\ 2a & a + b & 2b\\ 1 & 1 & 1 \end{array} \right| = (a - b)^3;$

(2)  $\left| \begin{array}{ccc}ax + by & ay + bz & az + bx\\ ay + bz & az + bx & ax + by\\ az + bx & ax + by & ay + bz \end{array} \right| = (a^3 +b^3)\left| \begin{array}{ccc}x & y & z\\ y & z & x\\ z & x & y \end{array} \right|;$

(3)  $\left| \begin{array}{llll}a^2 & (a + 1)^2 & (a + 2)^2 & (a + 3)^2\\ b^2 & (b + 1)^2 & (\dot{b} +2)^2 & (b + 3)^2\\ c^2 & (c + 1)^2 & (c + 2)^2 & (c + 3)^2\\ d^2 & (d + 1)^2 & (d + 2)^2 & (d + 3)^2 \end{array} \right| = 0;$

1 1 1 1 a b c d  $a^2$  （20  $b^{2}$ $c^2$  （20  $a^4$  （20  $b^4$  （20  $c^4$  （20  $d^4$

$$
= (a - b) (a - c) (a - d) (b - c) (b - d) (c - d) (a + b + c + d);
$$

(5)  $\left| \begin{array}{cccc}x & -1 & 0 & 0\\ 0 & x & -1 & 0\\ 0 & 0 & x & -1\\ a_0 & a_1 & a_2 & a_3 \end{array} \right| = a_3x^3 +a_2x^2 +a_1x + a_0.$

7. 设  $n$  阶行列式  $D = \operatorname{det}(a_{ij})$ ，把  $D$  上下翻转、或逆时针旋转  $90^{\circ}$  或依副对角线翻转，依次得

$$
D _ {1} = \left| \begin{array}{c c c} a _ {n 1} & \dots & a _ {n n} \\ \vdots & & \vdots \\ a _ {1 1} & \dots & a _ {1 n} \end{array} \right|, D _ {2} = \left| \begin{array}{c c c} a _ {1 n} & \dots & a _ {n n} \\ \vdots & & \vdots \\ a _ {1 1} & \dots & a _ {n 1} \end{array} \right|, D _ {3} = \left| \begin{array}{c c c} a _ {a n} & \dots & a _ {1 n} \\ \vdots & & \vdots \\ a _ {n 1} & \dots & a _ {1 1} \end{array} \right|,
$$

证明  $D_{1} = D_{2} = (-1)^{\frac{n(n - 1)}{2}}D$  ，  $D_{3} = D$

8. 计算下列各行列式  $(D_{k}$  为  $k$  阶行列式）：

（1）  $D_{n} = \left| \begin{array}{lll}a & & 1\\ & \ddots & \\ 1 & & a \end{array} \right|$  ，其中对角线上元素都是  $a$  ，未写出的元素都是0；

(2)  $D_{n} = \left| \begin{array}{cccc}a & x & \dots & a\\ \vdots & \vdots & & \vdots \\ a & a & \dots & x \end{array} \right|$

(3)  $D_{n+1} = \left| \begin{array}{cccc} a^n & (a-1)^n & \cdots & (a-n)^n \\ a^{n-1} & (a-1)^{n-1} & \cdots & (a-n)^{n-1} \\ \vdots & \vdots & & \vdots \\ a & a-1 & \cdots & a-n \\ 1 & 1 & \cdots & 1 \end{array} \right|$ , 提示: 利用范德蒙德行列式的结果;

（4）  $D_{2n} = \left| \begin{array}{cccccc}a_n & & & & & b_n\\ & \ddots & & & \ddots & \\ & & a_1 & b_1 & & \\ & & c_1 & d_1 & & \\ & \ddots & & & \ddots & \\ c_n & & & & & d_n \end{array} \right|$  ，其中未写出的元素都是0；

(5)  $D_{n} = \left| \begin{array}{cccc}1 + a_{1} & a_{1} & \dots & a_{1}\\ a_{2} & 1 + a_{2} & \dots & a_{2}\\ \vdots & \vdots & & \vdots \\ a_{n} & a_{n} & \dots & 1 + a_{n} \end{array} \right|$

(6)  $D_{n} = \operatorname{det}(a_{ij})$ , 其中  $a_{ij} = |i - j|$ ;

(7)  $D_{n} = \left| \begin{array}{cccc}1 + a_{1} & 1 & \dots & 1\\ 1 & 1 + a_{2} & \dots & 1\\ \vdots & \vdots & & \vdots \\ 1 & 1 & \dots & 1 + a_{n} \end{array} \right|$  ，其中  $a_1a_2\dots a_n\neq 0.$

9. 设  $D = \left| \begin{array}{cccc}3 & 1 & -1 & 2\\ -5 & 1 & 3 & -4\\ 2 & 0 & 1 & -1\\ 1 & -5 & 3 & -3 \end{array} \right|$  ，  $D$  的  $(i,j)$  元的代数余子式记作  $A_{ij}$  ，求

$$
A _ {3 1} + 3 A _ {3 2} - 2 A _ {3 3} + 2 A _ {3 4}.
$$

# 第2章 矩阵及其运算

# §1 线性方程组和矩阵

# 一、线性方程组

设有  $n$  个未知数  $m$  个方程的线性方程组

$$
\left\{ \begin{array}{l} a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n} = b _ {1}, \\ a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n} = b _ {2}, \\ \dots \dots \dots \dots \\ a _ {m 1} x _ {1} + a _ {m 2} x _ {2} + \dots + a _ {m n} x _ {n} = b _ {m}, \end{array} \right. \tag {1}
$$

其中  $a_{ij}$  是第  $i$  个方程的第  $j$  个未知数的系数， $b_{i}$  是第  $i$  个方程的常数项， $i = 1, 2, \dots, m; j = 1, 2, \dots, n$ ，当常数项  $b_{1}, b_{2}, \dots, b_{m}$  不全为零时，线性方程组（1）叫做元非齐次线性方程组，当  $b_{1}, b_{2}, \dots, b_{m}$  全为零时，(1)式成为

$$
\left\{ \begin{array}{l} a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n} = 0, \\ a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n} = 0, \\ \dots \dots \dots \dots \\ a _ {m 1} x _ {1} + a _ {m 2} x _ {2} + \dots + a _ {m n} x _ {n} = 0, \end{array} \right. \tag {2}
$$

叫做  $n$  元齐次线性方程组

$n$  元线性方程组往往简称为线性方程组或方程组

对于  $n$  元齐次线性方程组（2）， $x_{1} = x_{2} = \dots = x_{n} = 0$  一定是它的解，这个解叫做齐次线性方程组（2）的零解。如果一组不全为零的数是（2）的解，则它叫做齐次线性方程组（2）的非零解。齐次线性方程组（2）一定有零解，但不一定有非零解。

例如

$$
\text {①} \left\{ \begin{array}{l} x - y = 0, \\ x + y = 2; \end{array} \right. \quad \text {②} \left\{ \begin{array}{l} x - y = 0, \\ x + y = 1, \\ x + y = 2; \end{array} \right. \quad \text {③} \left\{ \begin{array}{l} x _ {1} - x _ {2} = 0, \\ 2 x _ {1} - 2 x _ {2} = 0, \\ 3 x _ {1} - 3 x _ {2} = 0 \end{array} \right.
$$

就是三个二元线性方程组，并且③是齐次方程组

下面讨论这三个方程组的解. 方程组①：因其系数行列式  $D = \left| \begin{array}{cc}1 & -1\\ 1 & 1 \end{array} \right| \neq 0$  知其有惟一解  $x = y = 1$ ；方程组②：显然不存在数  $x$  和  $y$  使  $x + y = 1$  和  $x + y = 2$  同时成立，故方程组②无解；方程组③：设  $s$  为任一数，那么  $x_{1} = x_{2} = s$  是③的解，从而方程组③有无限多个解.

这样看来，对于线性方程组需要讨论以下问题：（1）它是否有解？（2）在有解时它的解是否惟一？（3）如果有多个解，如何求出它的所有解？

要强调的是，对于线性方程组（1）上述诸问题的答案完全取决于它的  $m \times n$  个系数  $a_{ij} (i = 1,2,\dots,m; j = 1,2,\dots,n)$  和右端的常数项  $b_1, b_2, \dots, b_m$  所构成的  $m$  行  $n + 1$  列的矩形数表：

$$
\begin{array}{c c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} & b _ {1} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} & b _ {2} \\ \vdots & \vdots & & \vdots & \vdots \\ a _ {m 1} & a _ {m 2} & \dots & a _ {m n} & b _ {m}, \end{array}
$$

这里横排称为行，竖排称为列；而对于齐次线性方程组（2）的相应问题的答案也完全取决于它的  $m \times n$  个系数  $a_{ij} (i = 1, 2, \dots, m; j = 1, 2, \dots, n)$  所构成的  $m$  行  $n$  列的矩形数表：

$$
\begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {m 1} & a _ {m 2} & \dots & a _ {m n}. \end{array}
$$

由此我们来引入矩阵的概念

# 二、矩阵的定义

定义1 由  $m \times n$  个数  $a_{ij} (i = 1,2,\dots,m; j = 1,2,\dots,n)$  排成的  $m$  行  $n$  列的数表

$$
\begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {m 1} & a _ {m 2} & \dots & a _ {m n} \end{array}
$$

称为  $m$  行  $n$  列矩阵，简称  $m \times n$  矩阵。为表示它是一个整体，总是加一个括弧，并用大写黑体字母表示它，记作

$$
\boldsymbol {A} = \left( \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {m 1} & a _ {m 2} & \dots & a _ {m n} \end{array} \right),
$$

这  $m \times n$  个数称为矩阵  $\mathbf{A}$  的元素，简称为元，数  $a_{ij}$  位于矩阵  $\mathbf{A}$  的第  $i$  行第  $j$  列，称为矩阵  $\mathbf{A}$  的  $(i,j)$  元。以数  $a_{ij}$  为  $(i,j)$  元的矩阵可简记作  $(a_{ij})$  或  $(a_{ij})_{m \times n}$ 。 $m \times n$  矩阵  $\mathbf{A}$  也记作  $A_{m \times n}$ 。

元素是实数的矩阵称为实矩阵，元素是复数的矩阵称为复矩阵，本书中的矩阵除特别说明外，都指实矩阵.

行数与列数都等于  $n$  的矩阵称为  $n$  阶矩阵或  $n$  阶方阵.  $n$  阶矩阵  $\mathbf{A}$  也记作  $A_{n}$ .

只有一行的矩阵

$$
\boldsymbol {A} = \left(a _ {1} a _ {2} \dots a _ {n}\right)
$$

称为行矩阵，又称行向量.为避免元素间的混淆，行矩阵也记作

$$
\boldsymbol {A} = \left(a _ {1}, a _ {2}, \dots , a _ {n}\right).
$$

只有一列的矩阵

$$
\boldsymbol {B} = \left( \begin{array}{c} b _ {1} \\ b _ {2} \\ \vdots \\ b _ {m} \end{array} \right)
$$

称为列矩阵，又称列向量

两个矩阵的行数相等、列数也相等时，就称它们是同型矩阵.如果  $A = (a_{ij})$  与  $\pmb {B} = (b_{ij})$  是同型矩阵，并且它们的对应元素相等，即

$$
a _ {i j} = b _ {i j} (i = 1, 2, \dots , m; j = 1, 2, \dots , n),
$$

那么就称矩阵  $A$  与矩阵  $\pmb{B}$  相等，记作

$$
\boldsymbol {A} = \boldsymbol {B}.
$$

元素都是零的矩阵称为零矩阵，记作  $o$  注意不同型的零矩阵是不同的

例1 对于非齐次线性方程组

$$
\left\{ \begin{array}{l} a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n} = b _ {1}, \\ a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n} = b _ {2}, \\ \dots \dots \dots \dots \\ a _ {m 1} x _ {1} + a _ {m 2} x _ {2} + \dots + a _ {m n} x _ {n} = b _ {m}, \end{array} \right. \tag {1}
$$

有如下几个有用的矩阵：

$$
\boldsymbol {A} = \left(a _ {i j}\right), \boldsymbol {x} = \left( \begin{array}{l} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right), \boldsymbol {b} = \left( \begin{array}{l} b _ {1} \\ b _ {2} \\ \vdots \\ b _ {m} \end{array} \right), \boldsymbol {B} = \left( \begin{array}{l l l l l} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} & b _ {1} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} & b _ {2} \\ \vdots & \vdots & & \vdots & \vdots \\ a _ {m 1} & a _ {m 2} & \dots & a _ {m n} & b _ {m} \end{array} \right),
$$

其中  $A$  称为系数矩阵， $x$  称为未知数矩阵， $b$  称为常数项矩阵， $B$  称为增广矩阵

矩阵的应用非常广泛，下面再举几例

例2 某厂向三个商店（编号1，2，3）发送四种产品（编号I，Ⅱ，Ⅲ，Ⅳ）的数量可列成矩阵

$$
\begin{array}{r l} & \text {商 店} \\ & \text {I} \quad \text {I I} \quad \text {I I I} \quad \text {I I I} \\ & 1 \\ & A = 2 \\ & 3 \end{array} \left( \begin{array}{l l l l} a _ {1 1} & a _ {1 2} & a _ {1 3} & a _ {1 4} \\ a _ {2 1} & a _ {2 2} & a _ {2 3} & a _ {2 4} \\ a _ {3 1} & a _ {3 2} & a _ {3 3} & a _ {3 4} \end{array} \right),
$$

其中  $a_{ij}$  为工厂向第  $i$  家商店发送第  $j$  种产品的数量

这四种产品的单价及单件质量也可列成矩阵

产品 单价 单件质量

$$
\boldsymbol {B} = \begin{array}{l} \mathrm {I} \\ \mathrm {I I} \\ \mathrm {I I} \\ \mathrm {V} \end{array} \left( \begin{array}{c c} b _ {1 1} & b _ {1 2} \\ b _ {2 1} & b _ {2 2} \\ b _ {3 1} & b _ {3 2} \\ b _ {4 1} & b _ {4 2} \end{array} \right),
$$

其中  $b_{i1}$  为第  $i$  种产品的单价， $b_{i2}$  为第  $i$  种产品的单件质量。

例3 四个城市间的单向航线如图2.1所示. 若令

1,从  $i$  市到  $j$  市有1条单向航线， $a_{ij} = \left\{ \begin{array}{ll}1, & \text{从} i \text{市到} j \text{市有} 1 \text{条单向航线，}\\ 0, & \text{从} i \text{市到} j \text{市没有单向航线，} \end{array} \right.$

则图2.1可用矩阵表示为

$$
\boldsymbol {A} = \left(a _ {i j}\right) = \left( \begin{array}{l l l l} 0 & 1 & 1 & 1 \\ 1 & 0 & 0 & 0 \\ 0 & 1 & 0 & 0 \\ 1 & 0 & 1 & 0 \end{array} \right).
$$

![](file:///Users/jance/MinerU/线性代数（第六版） (同济大学数学系) (z-library.sk, 1lib.sk, z-lib.sk).pdf-9a8cf768-e6c4-404e-a7ec-592023abdf92/images/2d2c662705d1cd71aba255e5bd12c0b3cd295fdaf8bfa7d03d679ef604599568.jpg)



图2.1


一般地，若干个点之间的单向通道都可用这样的矩阵表示

例4  $n$  个变量  $x_{1}, x_{2}, \dots, x_{n}$  与  $m$  个变量  $y_{1}, y_{2}, \dots, y_{m}$  之间的关系式

$$
\left\{ \begin{array}{l} y _ {1} = a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n}, \\ y _ {2} = a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n}, \\ \dots \dots \dots \dots \\ y _ {m} = a _ {m 1} x _ {1} + a _ {m 2} x _ {2} + \dots + a _ {m n} x _ {n} \end{array} \right. \tag {3}
$$

表示一个从变量  $x_{1}, x_{2}, \cdots, x_{n}$  到变量  $y_{1}, y_{2}, \cdots, y_{m}$  的线性变换，其中  $a_{ij}$  为常数。线性变换（3）的系数  $a_{ij}$  构成矩阵  $A = (a_{ij})_{m \times n}$ 。

给定了线性变换（3），它的系数所构成的矩阵（称为系数矩阵）也就确定。反之，如果给出一个矩阵作为线性变换的系数矩阵，则线性变换也就确定。在这个意义上，线性变换和矩阵之间存在着一一对应的关系。

例如线性变换

$$
\left\{ \begin{array}{l} y _ {1} = \lambda_ {1} x _ {1}, \\ y _ {2} = \lambda_ {2} x _ {2}, \\ \dots \dots \dots \dots \\ y _ {n} = \lambda_ {n} x _ {n} \end{array} \right.
$$

对应  $\pmb{\alpha}$  阶方阵

$$
\boldsymbol {\Lambda} = \left( \begin{array}{c c c c} \lambda_ {1} & 0 & \dots & 0 \\ 0 & \lambda_ {2} & \dots & 0 \\ \vdots & \vdots & & \vdots \\ 0 & 0 & \dots & \lambda_ {n} \end{array} \right).
$$

这个方阵的特点是：从左上角到右下角的直线（叫做对角线）以外的元素都是0.这种方阵称为对角矩阵，简称对角阵.对角阵也记作

$$
\Lambda = \operatorname {d i a g} \left(\lambda_ {1}, \lambda_ {2}, \dots , \lambda_ {n}\right);
$$

特别当  $\lambda_{1} = \lambda_{2} = \dots = \lambda_{n} = 1$  时的线性变换叫做恒等变换，它对应的  $n$  阶方阵

$$
\boldsymbol {E} = \left( \begin{array}{c c c c} 1 & 0 & \dots & 0 \\ 0 & 1 & \dots & 0 \\ \vdots & \vdots & & \vdots \\ 0 & 0 & \dots & 1 \end{array} \right)
$$

叫做  $n$  阶单位矩阵，简称单位阵.这个方阵的特点是：对角线上的元素都是1,其他元素都是0.即单位阵  $\pmb{E}$  的  $(i,j)$  元  $e_{ij}$  为

$$
e _ {i j} = \left\{ \begin{array}{l l} 1, \text {当} i = j, \\ 0, \text {当} i \neq j \end{array} \right. (i, j = 1, 2, \dots , n).
$$

由于矩阵和线性变换之间存在一一对应的关系，因此可以利用矩阵来研究线性变换，也可以利用线性变换来解释矩阵的含义.

例如矩阵  $\left( \begin{array}{ll}1 & 0\\ 0 & 0 \end{array} \right)$  所对应的线性变换

$$
\left\{ \begin{array}{l} x _ {1} = x, \\ y _ {1} = 0 \end{array} \right.
$$

可看作是  $xOy$  平面上把向量  $\overrightarrow{OP} = \binom{x}{y}$  变换为向量  $\overrightarrow{OP_1} = \binom{x_1}{y_1} = \binom{x}{0}$  的变换（或看作把点  $P$  变换为点  $P_{1}$  的变换，参看图2.2），由于向量  $\overrightarrow{OP_1}$  是向量  $\overrightarrow{OP}$  在  $x$  轴上的投影向量（即点  $P_{1}$  是点  $P$  在  $x$  轴上的投影），因此这是一个投影变换

![](file:///Users/jance/MinerU/线性代数（第六版） (同济大学数学系) (z-library.sk, 1lib.sk, z-lib.sk).pdf-9a8cf768-e6c4-404e-a7ec-592023abdf92/images/1da79f25f59a43c7f3b5c3a01ea9f5c3a6c52af0e38bf5c706abce3b00685bc1.jpg)



图2.2


![](file:///Users/jance/MinerU/线性代数（第六版） (同济大学数学系) (z-library.sk, 1lib.sk, z-lib.sk).pdf-9a8cf768-e6c4-404e-a7ec-592023abdf92/images/8049feeab2d9be9da15554a69d2f43436a05edf61c0a582819f4918ae0551db4.jpg)



图2.3


又如矩阵  $\left( \begin{array}{cc}\cos \varphi & -\sin \varphi \\ \sin \varphi & \cos \varphi \end{array} \right)$  对应的线性变换

$$
\left\{ \begin{array}{l} x _ {1} = x \cos \varphi - y \sin \varphi , \\ y _ {1} = x \sin \varphi + y \cos \varphi \end{array} \right.
$$

把  $xOy$  平面上的向量  $\overrightarrow{OP} = \binom{x}{y}$  变换为向量  $\overrightarrow{OP_1} = \binom{x_1}{y_1}$ . 设  $\overrightarrow{OP}$  的长度为  $r$ , 辐角为  $\theta$ , 即设  $x = r\cos \theta, y = r\sin \theta$ , 那么

$$
x _ {1} = r (\cos \varphi \cos \theta - \sin \varphi \sin \theta) = r \cos (\theta + \varphi),
$$

$$
y _ {1} = r (\sin \varphi \cos \theta + \cos \varphi \sin \theta) = r \sin (\theta + \varphi),
$$

表明  $\overrightarrow{OP_1}$  的长度为  $r$  而辐角为  $\theta +\varphi$  因此，这是把向量  $\overrightarrow{OP}$  （依逆时针方向）旋转  $\varphi$  角（即把点  $P$  以原点为中心逆时针旋转  $\varphi$  角）的旋转变换（参看图2.3）

# § 2 矩阵的运算

# 一、矩阵的加法

定义2 设有两个  $m \times n$  矩阵  $A = (a_{ij})$  和  $B = (b_{ij})$ ，那么矩阵  $A$  与  $B$  的和记

作  $A + B$  ，规定为

$$
\boldsymbol {A} + \boldsymbol {B} = \left( \begin{array}{c c c c} a _ {1 1} + b _ {1 1} & a _ {1 2} + b _ {1 2} & \dots & a _ {1 n} + b _ {1 n} \\ a _ {2 1} + b _ {2 1} & a _ {2 2} + b _ {2 2} & \dots & a _ {2 n} + b _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {m 1} + b _ {m 1} & a _ {m 2} + b _ {m 2} & \dots & a _ {m n} + b _ {m n} \end{array} \right).
$$

应该注意，只有当两个矩阵是同型矩阵时，这两个矩阵才能进行加法运算.

矩阵加法满足下列运算规律（设  $A, B, C$  都是  $m \times n$  矩阵）：

（i）  $A + B = B + A$

(ii)  $(A + B) + C = A + (B + C)$ .

设矩阵  $A = (a_{ij})$  ，记

$$
- \boldsymbol {A} = \left(- a _ {i j}\right),
$$

$-A$  称为矩阵  $A$  的负矩阵，显然有

$$
\boldsymbol {A} + (- \boldsymbol {A}) = \boldsymbol {0},
$$

由此规定矩阵的减法为

$$
\boldsymbol {A} - \boldsymbol {B} = \boldsymbol {A} + (- \boldsymbol {B}).
$$

# 二、数与矩阵相乘

定义3数  $\lambda$  与矩阵  $A$  的乘积记作  $\lambda A$  或  $A\lambda$  ，规定为

$$
\lambda A = A \lambda = \left( \begin{array}{c c c c} \lambda a _ {1 1} & \lambda a _ {1 2} & \dots & \lambda a _ {1 n} \\ \lambda a _ {2 1} & \lambda a _ {2 2} & \dots & \lambda a _ {2 n} \\ \vdots & \vdots & & \vdots \\ \lambda a _ {m 1} & \lambda a _ {m 2} & \dots & \lambda a _ {m n} \end{array} \right).
$$

数乘矩阵满足下列运算规律（设  $A, B$  为  $m \times n$  矩阵， $\lambda, \mu$  为数）：

（i）  $(\lambda \mu)A = \lambda (\mu A)$

（ii）  $(\lambda +\mu)A = \lambda A + \mu A$

（iii）  $\lambda (A + B) = \lambda A + \lambda B.$

矩阵加法与数乘矩阵统称为矩阵的线性运算

# 三、矩阵与矩阵相乘

设有两个线性变换

$$
\left\{ \begin{array}{l} y _ {1} = a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + a _ {1 3} x _ {3}, \\ y _ {2} = a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + a _ {2 3} x _ {3}, \end{array} \right. \tag {4}
$$

$$
\left\{ \begin{array}{l} x _ {1} = b _ {1 1} t _ {1} + b _ {1 2} t _ {2}, \\ x _ {2} = b _ {2 1} t _ {1} + b _ {2 2} t _ {2}, \\ x _ {3} = b _ {3 1} t _ {1} + b _ {3 2} t _ {2}, \end{array} \right. \tag {5}
$$

若想求出从  $t_1, t_2$  到  $y_1, y_2$  的线性变换，可将（5）代入（4），便得

$$
\left\{ \begin{array}{l} y _ {1} = \left(a _ {1 1} b _ {1 1} + a _ {1 2} b _ {2 1} + a _ {1 3} b _ {3 1}\right) t _ {1} + \left(a _ {1 1} b _ {1 2} + a _ {1 2} b _ {2 2} + a _ {1 3} b _ {3 2}\right) t _ {2}, \\ y _ {2} = \left(a _ {2 1} b _ {1 1} + a _ {2 2} b _ {2 1} + a _ {2 3} b _ {3 1}\right) t _ {1} + \left(a _ {2 1} b _ {1 2} + a _ {2 2} b _ {2 2} + a _ {2 3} b _ {3 2}\right) t _ {2}. \end{array} \right. \tag {6}
$$

线性变换(6)可看成是先作线性变换(5)再作线性变换(4)的结果.我们把线性变换(6)叫做线性变换(4)与(5)的乘积，相应地把(6)所对应的矩阵定义为(4)与(5)所对应的矩阵的乘积，即

$$
\left( \begin{array}{l l l} a _ {1 1} & a _ {1 2} & a _ {1 3} \\ a _ {2 1} & a _ {2 2} & a _ {2 3} \end{array} \right) \left( \begin{array}{l l} b _ {1 1} & b _ {1 2} \\ b _ {2 1} & b _ {2 2} \\ b _ {3 1} & b _ {3 2} \end{array} \right) = \left( \begin{array}{l l l} a _ {1 1} b _ {1 1} + a _ {1 2} b _ {2 1} + a _ {1 3} b _ {3 1} & a _ {1 1} b _ {1 2} + a _ {1 2} b _ {2 2} + a _ {1 3} b _ {3 2} \\ a _ {2 1} b _ {1 1} + a _ {2 2} b _ {2 1} + a _ {2 3} b _ {3 1} & a _ {2 1} b _ {1 2} + a _ {2 2} b _ {2 2} + a _ {2 3} b _ {3 2} \end{array} \right).
$$

一般地，我们有

定义4 设  $A = (a_{ij})$  是一个  $m \times s$  矩阵,  $B = (b_{ij})$  是一个  $s \times n$  矩阵, 那么规定矩阵  $A$  与矩阵  $B$  的乘积是一个  $m \times n$  矩阵  $C = (c_{ij})$ , 其中

$$
\begin{array}{l} c _ {i j} = a _ {i 1} b _ {1 j} + a _ {i 2} b _ {2 j} + \dots + a _ {i s} b _ {s j} = \sum_ {k = 1} ^ {s} a _ {i k} b _ {k j} \\ (i = 1, 2, \dots , m; j = 1, 2, \dots , n), \tag {7} \\ \end{array}
$$

并把此乘积记作

$$
C = A B.
$$

按此定义，一个  $1 \times s$  行矩阵与一个  $s \times 1$  列矩阵的乘积是一个1阶方阵，也就是一个数

$$
\left(a _ {i 1}, a _ {i 2}, \dots , a _ {i s}\right) \left( \begin{array}{c} b _ {1 j} \\ b _ {2 j} \\ \vdots \\ b _ {s j} \end{array} \right) = a _ {i 1} b _ {1 j} + a _ {i 2} b _ {2 j} + \dots + a _ {i s} b _ {s j} = \sum_ {k = 1} ^ {s} a _ {i k} b _ {k j} = c _ {i j},
$$

由此表明乘积矩阵  $AB = C$  的  $(i,j)$  元  $c_{ij}$  就是  $A$  的第  $i$  行与  $B$  的第  $j$  列的乘积

必须注意：只有当第一个矩阵（左矩阵）的列数等于第二个矩阵（右矩阵）的行数时，两个矩阵才能相乘

例5 求矩阵

$$
\begin{array}{r} {\pmb {A} = \left( \begin{array}{c c c c} {4} & {- 1} & {2} & {1} \\ {1} & {1} & {0} & {3} \\ {0} & {3} & {1} & {4} \end{array} \right) \quad \text {与} \quad \pmb {B} = \left( \begin{array}{c c} {1} & {2} \\ {0} & {1} \\ {3} & {0} \\ {- 1} & {2} \end{array} \right)} \end{array}
$$

的乘积  $AB$

解 因为  $A$  是  $3 \times 4$  矩阵， $B$  是  $4 \times 2$  矩阵， $A$  的列数等于  $B$  的行数，所以矩阵  $A$  与  $B$  可以相乘，其乘积  $AB = C$  是一个  $3 \times 2$  矩阵. 按公式(7)有

$$
\begin{array}{l} \boldsymbol {C} = \boldsymbol {A} \boldsymbol {B} = \left( \begin{array}{r r r r} 4 & - 1 & 2 & 1 \\ 1 & 1 & 0 & 3 \\ 0 & 3 & 1 & 4 \end{array} \right) \left( \begin{array}{r r} 1 & 2 \\ 0 & 1 \\ 3 & 0 \\ - 1 & 2 \end{array} \right) \\ = \left( \begin{array}{c c} 4 \times 1 + (- 1) \times 0 + 2 \times 3 + 1 \times (- 1) & 4 \times 2 + (- 1) \times 1 + 2 \times 0 + 1 \times 2 \\ 1 \times 1 + 1 \times 0 + 0 \times 3 + 3 \times (- 1) & 1 \times 2 + 1 \times 1 + 0 \times 0 + 3 \times 2 \\ 0 \times 1 + 3 \times 0 + 1 \times 3 + 4 \times (- 1) & 0 \times 2 + 3 \times 1 + 1 \times 0 + 4 \times 2 \end{array} \right) \\ = \left( \begin{array}{c c} 9 & 9 \\ - 2 & 9 \\ - 1 & 1 1 \end{array} \right). \\ \end{array}
$$

例6 求矩阵

$$
\begin{array}{r} {\pmb {A} = \left( \begin{array}{c c} {- 2} & {4} \\ {1} & {- 2} \end{array} \right) \quad \text {与} \quad \pmb {B} = \left( \begin{array}{c c} {2} & {4} \\ {- 3} & {- 6} \end{array} \right)} \end{array}
$$

的乘积  $AB$  及  $BA$ .

解 按公式（7），有

$$
\begin{array}{l} \boldsymbol {A} \boldsymbol {B} = \left( \begin{array}{c c} - 2 & 4 \\ 1 & - 2 \end{array} \right) \left( \begin{array}{c c} 2 & 4 \\ - 3 & - 6 \end{array} \right) = \left( \begin{array}{c c} - 1 6 & - 3 2 \\ 8 & 1 6 \end{array} \right), \\ \boldsymbol {B} \boldsymbol {A} = \left( \begin{array}{l l} 2 & 4 \\ - 3 & - 6 \end{array} \right) \left( \begin{array}{l l} - 2 & 4 \\ 1 & - 2 \end{array} \right) = \left( \begin{array}{l l} 0 & 0 \\ 0 & 0 \end{array} \right). \\ \end{array}
$$

在例5中，  $A$  是  $3\times 4$  矩阵，  $B$  是  $4\times 2$  矩阵，乘积  $AB$  有意义而  $BA$  却没有意义.由此可知，在矩阵的乘法中必须注意矩阵相乘的顺序.  $AB$  是  $A$  左乘  $\pmb{B}$  （  $B$  被  $\mathbf{A}$  左乘）的乘积，  $BA$  是  $A$  右乘  $B$  的乘积，  $AB$  有意义时，  $BA$  可能没有意义.又若  $A$  是  $m\times n$  矩阵，  $B$  是  $n\times m$  矩阵，则  $AB$  与  $BA$  都有意义，但  $AB$  是  $m$  阶方阵， $BA$  是  $n$  阶方阵，当  $m\neq n$  时  $AB\neq BA.$  即使  $m = n$  ，即  $A,B$  是同阶方阵，如例6，  $A$  与  $\pmb{B}$  都是2阶方阵，从而  $AB$  与  $BA$  也都是2阶方阵，但  $AB$  与  $BA$  仍然可以不相

等.总之，矩阵的乘法不满足交换律，即在一般情形下，  $AB\neq BA$

对于两个  $n$  阶方阵  $\mathbf{A},\mathbf{B}$  ，若  $AB = BA$  ，则称方阵  $\mathbf{A}$  与  $\pmb{B}$  是可交换的

例6还表明，矩阵  $A \neq O, B \neq O$  ，但却有  $BA = O$  。这就提醒读者要特别注意：若有两个矩阵  $A, B$  满足  $AB = O$  ，不能得出  $A = O$  或  $B = O$  的结论；若  $A \neq O$  而  $A(X - Y) = O$  ，也不能得出  $X = Y$  的结论。

矩阵的乘法虽不满足交换律，但仍满足下列结合律和分配律（假设运算都是可行的）：

（i）  $(AB)C = A(BC)$

(ii)  $\lambda (AB) = (\lambda A)B = A(\lambda B)$  （其中  $\lambda$  为数）；

(iii)  $A(B + C) = AB + AC, (B + C)A = BA + CA.$

对于单位矩阵  $E$  ，容易验证

$$
E _ {m} A _ {m \times n} = A _ {m \times n}, A _ {m \times n} E _ {n} = A _ {m \times n},
$$

或简写成

$$
E A = A E = A.
$$

可见单位矩阵  $\pmb{E}$  在矩阵乘法中的作用类似于数1.

矩阵

$$
\lambda \boldsymbol {E} = \left( \begin{array}{c c c c c} \lambda & & & & \\ & \lambda & & & \\ & & \ddots & & \\ & & & \lambda \end{array} \right)
$$

称为纯量阵. 由  $(\lambda E)A = \lambda A, A(\lambda E) = \lambda A$  ，可知纯量阵  $\lambda E$  与矩阵  $A$  的乘积等于数  $\lambda$  与  $A$  的乘积. 当  $A$  为  $n$  阶方阵时，有

$$
\left(\lambda E _ {n}\right) A _ {n} = \lambda A _ {n} = A _ {n} \left(\lambda E _ {n}\right),
$$

表明纯量阵  $\lambda E$  与任何同阶方阵都是可交换的

有了矩阵的乘法，就可以定义矩阵的幂.设  $\pmb{A}$  是  $n$  阶方阵，定义

$$
A ^ {1} = A, A ^ {2} = A ^ {1} A ^ {1}, \dots , A ^ {k + 1} = A ^ {k} A ^ {1},
$$

其中  $k$  为正整数，这就是说， $A^k$  就是  $k$  个  $A$  连乘。显然只有方阵的幂才有意义。

由于矩阵乘法适合结合律，所以矩阵的幂满足以下运算规律：

$$
\boldsymbol {A} ^ {k} \boldsymbol {A} ^ {l} = \boldsymbol {A} ^ {k + l}, \quad (\boldsymbol {A} ^ {k}) ^ {l} = \boldsymbol {A} ^ {k l},
$$

其中  $k, l$  为正整数. 又因矩阵乘法一般不满足交换律，所以对于两个  $n$  阶矩阵  $\mathbf{A}$  与  $\mathbf{B}$ ，一般说来  $(\mathbf{AB})^k \neq \mathbf{A}^k \mathbf{B}^k$ ，只有当  $\mathbf{A}$  与  $\mathbf{B}$  可交换时，才有  $(\mathbf{AB})^k = \mathbf{A}^k \mathbf{B}^k$  类似可知，例如  $(\mathbf{A} + \mathbf{B})^2 = \mathbf{A}^2 + 2 \mathbf{A} \mathbf{B} + \mathbf{B}^2$ 、 $(\mathbf{A} - \mathbf{B})(\mathbf{A} + \mathbf{B}) = \mathbf{A}^2 - \mathbf{B}^2$  等公式，也只有当  $\mathbf{A}$  与  $\mathbf{B}$  可交换时才成立.

矩阵的乘法有着多方面的应用，下面举两个例子

例2（续） 前已得到两个矩阵：

产品

$$
\begin{array}{r l} & \text {高 活} \\ & \mathbf {A} = \begin{array}{l} 1 \\ 2 \\ 3 \end{array} \left( \begin{array}{l l l l} a _ {1 1} & a _ {1 2} & a _ {1 3} & a _ {1 4} \\ a _ {2 1} & a _ {2 2} & a _ {2 3} & a _ {2 4} \\ a _ {3 1} & a _ {3 2} & a _ {3 3} & a _ {3 4} \end{array} \right) \quad \text {和} \quad \mathbf {B} = \begin{array}{l} \mathrm {I} \\ \mathrm {I I} \\ \mathrm {I I I} \\ \mathrm {I V} \end{array} \left( \begin{array}{l l l} b _ {1 1} & b _ {1 2} \\ b _ {2 1} & b _ {2 2} \\ b _ {3 1} & b _ {3 2} \\ b _ {4 1} & b _ {4 2} \end{array} \right), \end{array}
$$

记  $C = AB$  那么

$$
c _ {i 1} = a _ {i 1} b _ {1 1} + a _ {i 2} b _ {2 1} + a _ {i 3} b _ {3 1} + a _ {i 4} b _ {4 1}
$$

是该厂向第  $i$  家商店所发产品的总价  $(i = 1,2,3)$

$$
c _ {i 2} = a _ {i 1} b _ {1 2} + a _ {i 2} b _ {2 2} + a _ {i 3} b _ {3 2} + a _ {i 4} b _ {4 2}
$$

是该厂向第  $i$  家商店所发产品的总质量  $(i = 1,2,3)$  ，因此可形象地写为

I II III IV 单价 单件质量

$$
\boldsymbol {C} = \boldsymbol {A B} = 2 \begin{array}{l l l l} 1 & a _ {1 1} & a _ {1 2} & a _ {1 3} \\ a _ {2 1} & a _ {2 2} & a _ {2 3} & a _ {2 4} \\ a _ {3 1} & a _ {3 2} & a _ {3 3} & a _ {3 4} \end{array} _ {3 \times 4} \quad \begin{array}{l l l l} \mathrm {I} & b _ {1 1} & & b _ {1 2} \\ \mathrm {I I} & b _ {2 1} & & b _ {2 2} \\ \mathrm {I I I} & b _ {3 1} & & b _ {3 2} \\ \mathrm {I V} & b _ {4 1} & & b _ {4 2} \end{array}
$$

总价 总质量

$$
\begin{array}{r} 1 = 2 \\ 3 \end{array} \left( \begin{array}{c c c} c _ {1 1} & & c _ {1 2} \\ c _ {2 1} & & c _ {2 2} \\ c _ {3 1} & & c _ {3 2} \end{array} \right) _ {3 \times 2}.
$$

进一步，如果  $D = \left( \begin{array}{rrr}1 & 1 & 1\\ 0 & -1 & 1 \end{array} \right)$  ，且

$$
\boldsymbol {H} = \boldsymbol {D} (\boldsymbol {A B}) = \boldsymbol {D C} = \left( \begin{array}{l l l} 1 & 1 & 1 \\ 0 & - 1 & 1 \end{array} \right) \left( \begin{array}{l l} c _ {1 1} & c _ {1 2} \\ c _ {2 1} & c _ {2 2} \\ c _ {3 1} & c _ {3 2} \end{array} \right) = \left( \begin{array}{l l} h _ {1 1} & h _ {1 2} \\ h _ {2 1} & h _ {2 2} \end{array} \right),
$$

那么  $h_{11}$  和  $h_{12}$  分别是该厂向三个商店发出产品的总价和总质量， $h_{21}$  和  $h_{22}$  分别是第3家商店超出第2家商店的价款和质量.

例7 上节例1中  $n$  元线性方程组（1）

$$
\left\{ \begin{array}{l} a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n} = b _ {1}, \\ a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n} = b _ {2}, \\ \dots \dots \dots \dots \\ a _ {m 1} x _ {1} + a _ {m 2} x _ {2} + \dots + a _ {m n} x _ {n} = b _ {m}, \end{array} \right. \tag {1}
$$

利用矩阵乘法可写成矩阵形式

$$
\boldsymbol {A} _ {m \times n} \boldsymbol {x} _ {n \times 1} = \boldsymbol {b} _ {m \times 1}, \tag {1'}
$$

其中  $A = (a_{ij})$  为系数矩阵，  $\pmb {x} = \begin{pmatrix} x_1\\ x_2\\ \vdots \\ x_n \end{pmatrix}$  为未知数矩阵，  $\pmb {b} = \begin{pmatrix} b_1\\ b_2\\ \vdots \\ b_m \end{pmatrix}$  为常数项矩阵.特别

当  $b = 0$  时得到  $m$  个方程的  $n$  元齐次线性方程组的矩阵形式

$$
\boldsymbol {A} _ {m \times n} \boldsymbol {x} _ {n \times 1} = \boldsymbol {0} _ {m \times 1}.
$$

又，上节例4中的线性变换

$$
\left\{ \begin{array}{l} y _ {1} = a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n}, \\ y _ {2} = a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n}, \\ \dots \dots \dots \dots \\ y _ {m} = a _ {m 1} x _ {1} + a _ {m 2} x _ {2} + \dots + a _ {m n} x _ {n}, \end{array} \right. \tag {3}
$$

利用矩阵的乘法，可记作

$$
y = A x, \tag {3'}
$$

其中

$$
\boldsymbol {A} = \left(a _ {i j}\right), \boldsymbol {x} = \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right), \boldsymbol {y} = \left( \begin{array}{c} y _ {1} \\ y _ {2} \\ \vdots \\ y _ {m} \end{array} \right).
$$

这里，列向量（列矩阵）  $\pmb{x}$  表示  $n$  个变量  $x_{1}, x_{2}, \dots, x_{n}$ ，列向量  $\pmb{y}$  表示  $m$  个变量  $y_{1}, y_{2}, \dots, y_{m}$ 。线性变换  $(3')$  把  $\pmb{x}$  变成  $\pmb{y}$ ，相当于用矩阵  $\pmb{A}$  去左乘  $\pmb{x}$  得到  $\pmb{y}$ 。

例如，由2.1节可知，用矩阵  $A = \begin{pmatrix} \cos \varphi & -\sin \varphi \\ \sin \varphi & \cos \varphi \end{pmatrix}$  左乘向量  $\overrightarrow{OP} = \begin{pmatrix} x \\ y \end{pmatrix}$ ，相当于把向量  $\overrightarrow{OP}$  按逆时针方向旋转  $\varphi$  角（参看图2.3）。进一步还可推知，用  $A^n = \begin{pmatrix} \cos \varphi & -\sin \varphi \\ \sin \varphi & \cos \varphi \end{pmatrix}$  左乘向量  $\overrightarrow{OP}$ ，相当于把向量  $\overrightarrow{OP}$  按逆时针方向旋转  $n$  个  $\varphi$  角，即旋转  $n\varphi$  角，而旋转  $n\varphi$  角的变换所对应的矩阵为  $\begin{pmatrix} \cos n\varphi & -\sin n\varphi \\ \sin n\varphi & \cos n\varphi \end{pmatrix}$ ，亦即成立

$$
\left( \begin{array}{l l} \cos \varphi & - \sin \varphi \\ \sin \varphi & \cos \varphi \end{array} \right) ^ {n} = \left( \begin{array}{l l} \cos n \varphi & - \sin n \varphi \\ \sin n \varphi & \cos n \varphi \end{array} \right).
$$

上式也可以按矩阵幂的定义来证明

# 四、矩阵的转置

定义5 把矩阵  $A$  的行换成同序数的列得到一个新矩阵，叫做  $A$  的转置矩阵，记作  $A^{\mathrm{T}}$

例如矩阵

$$
\boldsymbol {A} = \left( \begin{array}{c c c} 1 & 2 & 0 \\ 3 & - 1 & 1 \end{array} \right)
$$

的转置矩阵为

$$
\boldsymbol {A} ^ {\mathrm {T}} = \left( \begin{array}{c c} 1 & 3 \\ 2 & - 1 \\ 0 & 1 \end{array} \right).
$$

矩阵的转置也是一种运算，满足下述运算规律（假设运算都是可行的）：

（i）  $(A^{\mathrm{T}})^{\mathrm{T}} = A$

（ii）  $(A + B)^{\mathrm{T}} = A^{\mathrm{T}} + B^{\mathrm{T}}$

（iii）  $(\lambda A)^{\mathrm{T}} = \lambda A^{\mathrm{T}}$

（iv）  $(\boldsymbol {A}\boldsymbol {B})^{\mathrm{T}} = \boldsymbol{B}^{\mathrm{T}}\boldsymbol{A}^{\mathrm{T}}.$

这里仅证明(iv).设  $A = (a_{ij})_{m\times s},B = (b_{ij})_{s\times n}$  ，记  $\mathbf{AB} = \mathbf{C} = (c_{ij})_{m\times n},\mathbf{B}^{\mathrm{T}}\mathbf{A}^{\mathrm{T}} = \mathbf{D} =$ $(d_{ij})_{n\times m}$  .于是按公式（7），有

$$
c _ {j i} = \sum_ {k = 1} ^ {s} a _ {j k} b _ {k i},
$$

而  $\pmb{B}^{\mathrm{T}}$  的第  $i$  行为  $(b_{1i},\dots ,b_{si}),A^{\mathrm{T}}$  的第  $j$  列为  $(a_{j1},\dots ,a_{js})^{\mathrm{T}}$  ，因此

$$
d _ {i j} = \sum_ {k = 1} ^ {s} b _ {k i} a _ {j k} = \sum_ {k = 1} ^ {s} a _ {j k} b _ {k i},
$$

所以

$$
d _ {i j} = c _ {j i} \quad (i = 1, 2, \dots , n; j = 1, 2, \dots , m),
$$

即  $D = C^{\mathrm{T}}$  ，亦即

$$
\boldsymbol {B} ^ {\mathrm {T}} \boldsymbol {A} ^ {\mathrm {T}} = (\boldsymbol {A B}) ^ {\mathrm {T}}.
$$

证毕

例8 已知

$$
\boldsymbol {A} = \left( \begin{array}{c c c} 2 & 0 & - 1 \\ 1 & 3 & 2 \end{array} \right), \quad \boldsymbol {B} = \left( \begin{array}{c c c} 1 & 7 & - 1 \\ 4 & 2 & 3 \\ 2 & 0 & 1 \end{array} \right),
$$

求  $(AB)^{\mathrm{T}}$

解法1 因为

$$
\boldsymbol {A} \boldsymbol {B} = \left( \begin{array}{l l l} 2 & 0 & - 1 \\ 1 & 3 & 2 \end{array} \right) \left( \begin{array}{l l l} 1 & 7 & - 1 \\ 4 & 2 & 3 \\ 2 & 0 & 1 \end{array} \right) = \left( \begin{array}{l l l} 0 & 1 4 & - 3 \\ 1 7 & 1 3 & 1 0 \end{array} \right),
$$

所以

$$
\left(\boldsymbol {A} \boldsymbol {B}\right) ^ {\mathrm {T}} = \left( \begin{array}{c c} 0 & 1 7 \\ 1 4 & 1 3 \\ - 3 & 1 0 \end{array} \right).
$$

解法2

$$
\left(\boldsymbol {A} \boldsymbol {B}\right) ^ {\mathrm {T}} = \boldsymbol {B} ^ {\mathrm {T}} \boldsymbol {A} ^ {\mathrm {T}} = \left( \begin{array}{r r r} 1 & 4 & 2 \\ 7 & 2 & 0 \\ - 1 & 3 & 1 \end{array} \right) \left( \begin{array}{l l} 2 & 1 \\ 0 & 3 \\ - 1 & 2 \end{array} \right) = \left( \begin{array}{l l} 0 & 1 7 \\ 1 4 & 1 3 \\ - 3 & 1 0 \end{array} \right).
$$

设  $A$  为  $n$  阶方阵，如果满足  $A^{\mathrm{T}} = A$  ，即

$$
a _ {i j} = a _ {j i} \quad (i, j = 1, 2, \dots , n),
$$

那么  $\mathbf{A}$  称为对称矩阵，简称对称阵. 对称矩阵的特点是：它的元素以对角线为对称轴对应相等.

例9 设列矩阵  $X = (x_{1}, x_{2}, \dots, x_{n})^{\mathrm{T}}$  满足  $X^{\mathrm{T}}X = 1$ ,  $E$  为  $n$  阶单位矩阵,  $H = E - 2XX^{\mathrm{T}}$ , 证明  $H$  是对称矩阵, 且  $HH^{\mathrm{T}} = E$ .

证明前先提醒读者注意：  $X^{\mathrm{T}}X = x_1^2 +x_2^2 +\dots +x_n^2$  是一阶方阵，也就是一个数，而 $XX^{\mathrm{T}}$  是  $_n$  阶方阵.

证 因为

$$
\boldsymbol {H} ^ {\mathrm {T}} = \left(\boldsymbol {E} - 2 \boldsymbol {X} \boldsymbol {X} ^ {\mathrm {T}}\right) ^ {\mathrm {T}} = \boldsymbol {E} ^ {\mathrm {T}} - 2 \left(\boldsymbol {X} \boldsymbol {X} ^ {\mathrm {T}}\right) ^ {\mathrm {T}} = \boldsymbol {E} - 2 \boldsymbol {X} \boldsymbol {X} ^ {\mathrm {T}} = \boldsymbol {H},
$$

所以  $\pmb{H}$  是对称矩阵

$$
\begin{array}{l} H H ^ {\mathrm {T}} = H ^ {2} = \left(E - 2 X X ^ {\mathrm {T}}\right) ^ {2} = E - 4 X X ^ {\mathrm {T}} + 4 \left(X X ^ {\mathrm {T}}\right) \left(X X ^ {\mathrm {T}}\right) \\ = E - 4 X X ^ {\mathrm {T}} + 4 X \left(X ^ {\mathrm {T}} X\right) X ^ {\mathrm {T}} = E - 4 X X ^ {\mathrm {T}} + 4 X X ^ {\mathrm {T}} = E. \\ \end{array}
$$

# 五、方阵的行列式

定义6 由  $n$  阶方阵  $\mathbf{A}$  的元素所构成的行列式（各元素的位置不变），称为方阵  $\mathbf{A}$  的行列式，记作  $\operatorname*{det} A$  或  $|\mathbf{A}|$ .

应该注意，方阵与行列式是两个不同的概念， $n$  阶方阵是  $n^2$  个数按一定方式排成的数表，而  $n$  阶行列式则是这些数（也就是数表  $\mathbf{A}$ ）按一定的运算法则所确定的一个数。

由  $A$  确定  $|A|$  的这个运算满足下述运算规律（设  $A, B$  为  $n$  阶方阵， $\lambda$  为数）：

（i）  $|\mathbf{A}^{\mathrm{T}}| = |\mathbf{A}|$  （行列式性质1）；

（ii）  $|\lambda A| = \lambda^n |A|$

（iii）  $|\mathbf{AB}| = |\mathbf{A}||\mathbf{B}|$

我们仅证明（iii），且仅就  $n = 2$  的情形写出证明， $n \geqslant 3$  的情形类似可证.设 $\mathbf{A} = (a_{ij}), \mathbf{B} = (b_{ij})$  记四阶行列式

$$
D = \left| \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & 0 & 0 \\ a _ {2 1} & a _ {2 2} & 0 & 0 \\ - 1 & 0 & b _ {1 1} & b _ {1 2} \\ 0 & - 1 & b _ {2 1} & b _ {2 2} \end{array} \right| = \left| \begin{array}{c c} A & O \\ - E & B \end{array} \right|,
$$

由第1章例10可知  $D = |A||B|$  .今在  $D$  中以  $b_{11}$  乘第1列，  $b_{21}$  乘第2列都加到第3列上；再以  $b_{12}$  乘第1列，  $b_{22}$  乘第2列都加到第4列上，即

$$
\begin{array}{l} D \xlongequal {c _ {3} + b _ {1 1} c _ {1} + b _ {2 1} c _ {2}} \left| \begin{array}{l l l l} a _ {1 1} & a _ {1 2} & a _ {1 1} b _ {1 1} + a _ {1 2} b _ {2 1} & 0 \\ a _ {2 1} & a _ {2 2} & a _ {2 1} b _ {1 1} + a _ {2 2} b _ {2 1} & 0 \\ - 1 & 0 & 0 & b _ {1 2} \\ 0 & - 1 & 0 & b _ {2 2} \end{array} \right| \\ \underline {{\underline {{c _ {4} + b _ {1 2} c _ {1} + b _ {2 2} c _ {2}}}}} \left| \begin{array}{l l l l} a _ {1 1} & a _ {1 2} & a _ {1 1} b _ {1 1} + a _ {1 2} b _ {2 1} & a _ {1 1} b _ {1 2} + a _ {1 2} b _ {2 2} \\ a _ {2 1} & a _ {2 2} & a _ {2 1} b _ {1 1} + a _ {2 2} b _ {2 1} & a _ {2 1} b _ {1 2} + a _ {2 2} b _ {2 2} \\ - 1 & 0 & 0 & 0 \\ 0 & - 1 & 0 & 0 \end{array} \right| = \left| \begin{array}{c c} A & X \\ - E & O \end{array} \right|, \\ \end{array}
$$

其中二阶矩阵  $X = (x_{ij})$  ，因  $x_{ij} = a_{i1}b_{1j} + a_{i2}b_{2j}$  ，由公式（7）知  $X = AB$  .再对上式最后一个行列式作两次行对换：  $r_1\leftrightarrow r_3,r_2\leftrightarrow r_4$  ，得

$$
D = (- 1) ^ {2} \left| \begin{array}{c c} - E & O \\ A & X \end{array} \right| = (- 1) ^ {2} | - E | | X | = (- 1) ^ {2} (- 1) ^ {2} | X | = | X | = | A B |.
$$

于是

$$
\left| A B \right| = \left| A \right| \left| B \right|.
$$

证毕

由（iii）可知，对于  $n$  阶矩阵  $A, B$  ，一般来说  $AB \neq BA$  ，但总有

$$
\left| A B \right| = \left| B A \right|.
$$

例10行列式  $|\mathbf{A}|$  的各个元素的代数余子式  $A_{ij}$  所构成的如下的矩阵

$$
\boldsymbol {A} ^ {*} = \left( \begin{array}{c c c c} A _ {1 1} & A _ {2 1} & \dots & A _ {n 1} \\ A _ {1 2} & A _ {2 2} & \dots & A _ {n 2} \\ \vdots & \vdots & & \vdots \\ A _ {1 n} & A _ {2 n} & \dots & A _ {n n} \end{array} \right),
$$

称为矩阵  $A$  的伴随矩阵，简称伴随阵.试证

$$
A A ^ {*} = A ^ {*} A = | A | E.
$$

证设  $A = (a_{ij})$  ，记  $\mathbf{AA}^{*} = (b_{ij})$  ，则

$$
b _ {i j} = a _ {i 1} A _ {j 1} + a _ {i 2} A _ {j 2} + \dots + a _ {i n} A _ {j n} = \left\{ \begin{array}{l l} | \boldsymbol {A} |, & i = j, \\ 0, & i \neq j, \end{array} \right.
$$

故

$$
A A ^ {*} = \left( \begin{array}{c c c c} | A | & & & \\ & | A | & & \\ & & \ddots & \\ & & & | A | \end{array} \right) = | A | E.
$$

类似有

$$
A ^ {*} A = | A | E.
$$

# §3 逆矩阵

# 一、逆矩阵的定义、性质和求法

在数的乘法中，对不等于零的数  $a$  总存在惟一的数  $b$  ，使  $ab = ba = 1$  ，此数  $b$  即是  $a$  的倒数，即  $b = \frac{1}{a} = a^{-1}$  .利用倒数，数的除法可转化为乘积的形式：  $x\div a = x\cdot \frac{1}{a} = x\cdot a^{-1}$  ，这里  $a\neq 0.$  把这一思想应用到矩阵的运算中，并注意到单位矩阵 $E$  在矩阵的乘法中的作用与数1类似，由此我们引入逆矩阵的定义.

定义7 对于  $n$  阶矩阵  $\mathbf{A}$  ，如果有一个  $n$  阶矩阵  $\pmb{B}$  ，使

$$
A B = B A = E,
$$

则说矩阵  $A$  是可逆的，并把矩阵  $\pmb{B}$  称为  $A$  的逆矩阵，简称逆阵

如果矩阵  $A$  是可逆的，那么  $A$  的逆矩阵是惟一的.这是因为：若  $B, C$  都是  $A$  的逆矩阵，则有

$$
\boldsymbol {B} = \boldsymbol {B E} = \boldsymbol {B} (\boldsymbol {A C}) = (\boldsymbol {B A}) \boldsymbol {C} = \boldsymbol {E C} = \boldsymbol {C},
$$

所以  $\pmb{A}$  的逆矩阵是惟一的

$A$  的逆矩阵记作  $A^{-1}$  .即若  $AB = BA = E$  ，则  $B = A^{-1}$

定理1 若矩阵  $A$  可逆，则  $|A| \neq 0$ .

证  $A$  可逆，即有  $A^{-1}$  ，使  $AA^{-1} = E.$  故  $\left|A\right|\cdot \left|A^{-1}\right| = \left|E\right| = 1$  ，所以  $\mid A\mid \neq 0$

证毕

定理2 若  $|A| \neq 0$ ，则矩阵  $A$  可逆，且

$$
A ^ {- 1} = \frac {1}{| A |} A ^ {*}, \tag {8}
$$

其中  $A^{*}$  为矩阵  $A$  的伴随矩阵

证 由例10知

$$
A A ^ {*} = A ^ {*} A = | A | E,
$$

因  $|A|\neq 0$  ，故有

$$
A \frac {1}{| A |} A ^ {*} = \frac {1}{| A |} A ^ {*} A = E,
$$

所以，按逆矩阵的定义，即知  $\mathbf{A}$  可逆，且有

$$
A ^ {- 1} = \frac {1}{| A |} A ^ {\cdot}.
$$

证毕

当  $|A| = 0$  时， $A$  称为奇异矩阵，否则称非奇异矩阵。由上面两定理可知： $A$  是可逆矩阵的充分必要条件是  $|A| \neq 0$ ，即可逆矩阵就是非奇异矩阵。

由定理2，可得下述推论

推论 若  $AB = E$  （或  $BA = E$ ），则  $B = A^{-1}$

证  $|A|\cdot |B| = |E| = 1$  ，故  $|A|\neq 0$  ，因而  $A^{-1}$  存在，于是

$$
B = E B = (A ^ {- 1} A) B = A ^ {- 1} (A B) = A ^ {- 1} E = A ^ {- 1}.
$$

证毕

逆矩阵满足下述运算规律：

（i）若  $A$  可逆，则  $A^{-1}$  亦可逆，且  $(A^{-1})^{-1} = A$

（ii）若  $A$  可逆，数  $\lambda \neq 0$  ，则  $\lambda A$  可逆，且  $(\lambda A)^{-1} = \frac{1}{\lambda} A^{-1}$

（iii）若  $A, B$  为同阶矩阵且均可逆，则  $AB$  亦可逆，且

$$
\left(\boldsymbol {A} \boldsymbol {B}\right) ^ {- 1} = \boldsymbol {B} ^ {- 1} \boldsymbol {A} ^ {- 1}.
$$

证  $(AB)(B^{-1}A^{-1}) = A(BB^{-1})A^{-1} = AEA^{-1} = AA^{-1} = E$  ，由推论，即有 $(AB)^{-1} = B^{-1}A^{-1}$  证毕

（iv）若  $A$  可逆，则  $A^{\mathrm{T}}$  亦可逆，且  $(A^{\mathrm{T}})^{-1} = (A^{-1})^{\mathrm{T}}$

证  $A^{\mathrm{T}}(A^{-1})^{\mathrm{T}} = (A^{-1}A)^{\mathrm{T}} = E^{\mathrm{T}} = E,$

所以

$$
\left(\boldsymbol {A} ^ {\mathrm {T}}\right) ^ {- 1} = \left(\boldsymbol {A} ^ {- 1}\right) ^ {\mathrm {T}}.
$$

证毕

当  $A$  可逆时，还可定义

$$
\boldsymbol {A} ^ {0} = \boldsymbol {E}, \boldsymbol {A} ^ {- k} = (\boldsymbol {A} ^ {- 1}) ^ {k},
$$

其中  $k$  为正整数.这样，当  $\pmb{A}$  可逆，  $\lambda ,\mu$  为整数时，有

$$
A ^ {\lambda} A ^ {\mu} = A ^ {\lambda + \mu}, (A ^ {\lambda}) ^ {\mu} = A ^ {\lambda \mu}.
$$

例11 求二阶矩阵  $A = \begin{pmatrix} a & b \\ c & d \end{pmatrix}$  的逆矩阵.

解  $|A| = ad - bc, A^* = \left( \begin{array}{cc}d & -b\\ -c & a \end{array} \right),$

利用逆矩阵公式（8），当  $|A| \neq 0$  时，有

$$
\boldsymbol {A} ^ {- 1} = \frac {1}{| \boldsymbol {A} |} \boldsymbol {A} ^ {*} = \frac {1}{a d - b c} \left( \begin{array}{c c} d & - b \\ - c & a \end{array} \right).
$$

例12 求方阵

$$
\boldsymbol {A} = \left( \begin{array}{l l l} 1 & 2 & 3 \\ 2 & 2 & 1 \\ 3 & 4 & 3 \end{array} \right)
$$

的逆矩阵.

解 求得  $|A| = 2 \neq 0$  ，知  $A^{-1}$  存在. 再计算  $|A|$  的余子式

$$
M _ {1 1} = 2, \quad M _ {1 2} = 3, \quad M _ {1 3} = 2,
$$

$$
M _ {2 1} = - 6, \quad M _ {2 2} = - 6, \quad M _ {2 3} = - 2,
$$

$$
M _ {3 1} = - 4, \quad M _ {3 2} = - 5, \quad M _ {3 3} = - 2,
$$

得

$$
\boldsymbol {A} ^ {*} = \left( \begin{array}{c c c} M _ {1 1} & - M _ {2 1} & M _ {3 1} \\ - M _ {1 2} & M _ {2 2} & - M _ {3 2} \\ M _ {1 3} & - M _ {2 3} & M _ {3 3} \end{array} \right) = \left( \begin{array}{c c c} 2 & 6 & - 4 \\ - 3 & - 6 & 5 \\ 2 & 2 & - 2 \end{array} \right),
$$

所以

$$
A ^ {- 1} = \frac {1}{| A |} A ^ {*} = \left( \begin{array}{c c c} 1 & 3 & - 2 \\ - \frac {3}{2} & - 3 & \frac {5}{2} \\ 1 & 1 & - 1 \end{array} \right).
$$

# 二、逆矩阵的初步应用

可逆矩阵在线性代数中占有重要地位，它的应用是多方面的，下面举几个例子。例13 设

$$
\boldsymbol {A} = \left( \begin{array}{l l l} 1 & 2 & 3 \\ 2 & 2 & 1 \\ 3 & 4 & 3 \end{array} \right), \quad \boldsymbol {B} = \left( \begin{array}{l l} 2 & 1 \\ 5 & 3 \end{array} \right), \quad \boldsymbol {C} = \left( \begin{array}{l l} 1 & 3 \\ 2 & 0 \\ 3 & 1 \end{array} \right),
$$

求矩阵  $X$  使其满足

$$
A X B = C.
$$

解 若  $A^{-1}, B^{-1}$  存在, 则用  $A^{-1}$  左乘上式,  $B^{-1}$  右乘上式, 有

$$
A ^ {- 1} A X B B ^ {- 1} = A ^ {- 1} C B ^ {- 1},
$$

即

$$
\boldsymbol {X} = \boldsymbol {A} ^ {- 1} \boldsymbol {C} \boldsymbol {B} ^ {- 1}.
$$

由例12知  $|A| \neq 0$ ，而  $|B| = 1$ ，故知  $A, B$  都可逆，且

$$
\boldsymbol {A} ^ {- 1} = \left( \begin{array}{c c c} 1 & 3 & - 2 \\ - \frac {3}{2} & - 3 & \frac {5}{2} \\ 1 & 1 & - 1 \end{array} \right), \quad \boldsymbol {B} ^ {- 1} = \left( \begin{array}{c c} 3 & - 1 \\ - 5 & 2 \end{array} \right),
$$

于是

$$
\begin{array}{l} X = A ^ {- 1} C B ^ {- 1} = \left( \begin{array}{c c c} 1 & 3 & - 2 \\ - \frac {3}{2} & - 3 & \frac {5}{2} \\ 1 & 1 & - 1 \end{array} \right) \left( \begin{array}{l l} 1 & 3 \\ 2 & 0 \\ 3 & 1 \end{array} \right) \left( \begin{array}{c c} 3 & - 1 \\ - 5 & 2 \end{array} \right) \\ = \left( \begin{array}{l l} 1 & 1 \\ 0 & - 2 \\ 0 & 2 \end{array} \right) \left( \begin{array}{c c} 3 & - 1 \\ - 5 & 2 \end{array} \right) = \left( \begin{array}{l l} - 2 & 1 \\ 1 0 & - 4 \\ - 1 0 & 4 \end{array} \right). \\ \end{array}
$$

例14 设  $P=\left(\begin{array}{cc}1 & 2 \\ 1 & 4\end{array}\right), A=\left(\begin{array}{cc}1 & 0 \\ 0 & 2\end{array}\right), A P=P A$ ，求  $A^n$

解  $|P| = 2, P^{-1} = \frac{1}{2}\left( \begin{array}{rr}4 & -2\\ -1 & 1 \end{array} \right),$

$$
A = P A P ^ {- 1}, A ^ {2} = P A P ^ {- 1} P A P ^ {- 1} = P A ^ {2} P ^ {- 1}, \dots , A ^ {n} = P A ^ {n} P ^ {- 1},
$$

而

$$
\boldsymbol {\Lambda} = \left( \begin{array}{l l} 1 & 0 \\ 0 & 2 \end{array} \right), \boldsymbol {\Lambda} ^ {2} = \left( \begin{array}{l l} 1 & 0 \\ 0 & 2 \end{array} \right) \left( \begin{array}{l l} 1 & 0 \\ 0 & 2 \end{array} \right) = \left( \begin{array}{l l} 1 & 0 \\ 0 & 2 ^ {2} \end{array} \right), \dots , \boldsymbol {\Lambda} ^ {n} = \left( \begin{array}{l l} 1 & 0 \\ 0 & 2 ^ {n} \end{array} \right),
$$

故

$$
\begin{array}{l} \boldsymbol {A} ^ {n} = \left( \begin{array}{l l} 1 & 2 \\ 1 & 4 \end{array} \right) \left( \begin{array}{l l} 1 & 0 \\ 0 & 2 ^ {n} \end{array} \right) \frac {1}{2} \left( \begin{array}{l l} 4 & - 2 \\ - 1 & 1 \end{array} \right) = \frac {1}{2} \left( \begin{array}{l l} 1 & 2 ^ {n + 1} \\ 1 & 2 ^ {n + 2} \end{array} \right) \left( \begin{array}{l l} 4 & - 2 \\ - 1 & 1 \end{array} \right) \\ = \frac {1}{2} \left( \begin{array}{l l} 4 - 2 ^ {n + 1} & 2 ^ {n + 1} - 2 \\ 4 - 2 ^ {n + 2} & 2 ^ {n + 2} - 2 \end{array} \right) = \left( \begin{array}{l l} 2 - 2 ^ {n} & 2 ^ {n} - 1 \\ 2 - 2 ^ {n + 1} & 2 ^ {n + 1} - 1 \end{array} \right). \\ \end{array}
$$

设  $\varphi (x) = a_{0} + a_{1}x + \dots +a_{m}x^{m}$  为  $x$  的  $m$  次多项式，  $\mathbf{A}$  为  $n$  阶矩阵，记

$$
\varphi (A) = a _ {0} E + a _ {1} A + \dots + a _ {m} A ^ {m},
$$

$\varphi (A)$  称为矩阵  $A$  的  $m$  次多项式

因为矩阵  $A^k, A^l$  和  $\pmb{E}$  都是可交换的，所以矩阵  $\pmb{A}$  的两个多项式  $\varphi(A)$  和  $f(A)$  也是可交换的，即总有

$$
\varphi (A) f (A) = f (A) \varphi (A),
$$

从而  $A$  的几个多项式可以像数  $x$  的多项式一样相乘或分解因式.例如

$$
\begin{array}{l} (E + A) (2 E - A) = 2 E + A - A ^ {2}, \\ (E - A) ^ {3} = E - 3 A + 3 A ^ {2} - A ^ {3}. \\ \end{array}
$$

我们常用例14中计算  $A^k$  的方法来计算  $\mathbf{A}$  的多项式  $\varphi (A)$  ，这就是：

（i）如果  $A = P A P^{-1}$  ，则  $A^{k} = P A^{k}P^{-1}$  ，从而

$$
\begin{array}{l} \varphi (A) = a _ {0} E + a _ {1} A + \dots + a _ {m} A ^ {m} \\ = P a _ {0} E P ^ {- 1} + P a _ {1} A P ^ {- 1} + \dots + P a _ {m} A ^ {m} P ^ {- 1} = P \varphi (\Lambda) P ^ {- 1}. \\ \end{array}
$$

（ii）如果  $\Lambda = \mathrm{diag}(\lambda_1,\lambda_2,\dots ,\lambda_n)$  为对角矩阵，则  $\varLambda^{k}=\mathrm{diag}\left(\lambda_{1}^{k},\lambda_{2}^{k},\dots ,\lambda_{n}^{k}\right)$  从而

$$
\begin{array}{l} \varphi (\Lambda) = a _ {0} E + a _ {1} \Lambda + \dots + a _ {m} \Lambda^ {m} \\ = a _ {0} \left( \begin{array}{c c c c} 1 & & & \\ & 1 & & \\ & & \ddots & \\ & & & 1 \end{array} \right) + a _ {1} \left( \begin{array}{c c c c} \lambda_ {1} & & & \\ & \lambda_ {2} & & \\ & & \ddots & \\ & & & \lambda_ {n} \end{array} \right) + \dots + a _ {m} \left( \begin{array}{c c c c} \lambda_ {1} ^ {m} & & & \\ & \lambda_ {2} ^ {m} & & \\ & & \ddots & \\ & & & \lambda_ {n} ^ {m} \end{array} \right) \\ = \left( \begin{array}{c c c c} \varphi (\lambda_ {1}) & & & \\ & \varphi (\lambda_ {2}) & & \\ & & \ddots & \\ & & & \varphi (\lambda_ {n}) \end{array} \right). \\ \end{array}
$$

上式表明当  $\Lambda = \mathrm{diag}(\lambda_1, \lambda_2, \dots, \lambda_n)$  为  $n$  阶对角矩阵时， $\varphi(\Lambda)$  也是  $n$  阶对角矩阵，且它的第  $i$  个对角元为  $\varphi(\lambda_i)$ ，归结为数的多项式计算  $(i = 1, 2, \dots, n)$ ，这给计算  $\varphi(\Lambda)$  以及经由 (i) 来计算  $\varphi(A)$  带来很大的方便。请看下例，在第 5 章中将进一步讨论这个问题。

例15 设  $P = \left( \begin{array}{rrr} - 1 & 1 & 1\\ 1 & 0 & 2\\ 1 & 1 & -1 \end{array} \right),A = \left( \begin{array}{rrr}1 & & \\ & 2 & \\ & & -3 \end{array} \right),AP = PA,$

求  $\varphi (A) = A^3 +2A^2 -3A.$

解  $|P| = \left| \begin{array}{rrr} - 1 & 1 & 1\\ 1 & 0 & 2\\ 1 & 1 & -1 \end{array} \right|\stackrel {r_1 + r_3}{=}\left| \begin{array}{rrr}0 & 2 & 0\\ 1 & 0 & 2\\ 1 & 1 & -1 \end{array} \right| = 6,$

故  $P$  可逆，从而

$$
A = P A P ^ {- 1}, \varphi (A) = P \varphi (A) P ^ {- 1}.
$$

而  $\varphi (1) = 0,\varphi (2) = 10,\varphi (-3) = 0$  ，故  $\varphi (\Lambda) = \mathrm{diag}(0,10,0)$

$$
\begin{array}{l} \varphi (\boldsymbol {A}) = \boldsymbol {P} \varphi (\boldsymbol {A}) \boldsymbol {P} ^ {- 1} = \left( \begin{array}{c c c} - 1 & 1 & 1 \\ 1 & 0 & 2 \\ 1 & 1 & - 1 \end{array} \right) \left( \begin{array}{c c c} 0 & & \\ & 1 0 & \\ & & 0 \end{array} \right) \frac {1}{| \boldsymbol {P} |} \boldsymbol {P} ^ {*} \\ = \frac {1 0}{6} \left( \begin{array}{l l l} 0 & 1 & 0 \\ 0 & 0 & 0 \\ 0 & 1 & 0 \end{array} \right) \left( \begin{array}{c c c} A _ {1 1} & A _ {2 1} & A _ {3 1} \\ A _ {1 2} & A _ {2 2} & A _ {3 2} \\ A _ {1 3} & A _ {2 3} & A _ {3 3} \end{array} \right) = \frac {5}{3} \left( \begin{array}{c c c} A _ {1 2} & A _ {2 2} & A _ {3 2} \\ 0 & 0 & 0 \\ A _ {1 2} & A _ {2 2} & A _ {3 2} \end{array} \right), \\ \end{array}
$$

而

$$
A _ {1 2} = - \left| \begin{array}{l l} 1 & 2 \\ 1 & - 1 \end{array} \right| = 3, A _ {2 2} = \left| \begin{array}{c c} - 1 & 1 \\ 1 & - 1 \end{array} \right| = 0, A _ {3 2} = - \left| \begin{array}{c c} - 1 & 1 \\ 1 & 2 \end{array} \right| = 3,
$$

于是

$$
\varphi (\boldsymbol {A}) = 5 \left( \begin{array}{c c c} 1 & 0 & 1 \\ 0 & 0 & 0 \\ 1 & 0 & 1 \end{array} \right).
$$

# § 4 克拉默法则

在第1章例1中，我们利用二阶行列式求解了由两个二元线性方程组成的方程组.现在进行推广，介绍求解由  $n$  个  $n$  元线性方程组成的方程组的克拉默法则

含有  $n$  个未知数  $x_{1}, x_{2}, \dots, x_{n}$  的  $n$  个线性方程的方程组

$$
\left\{ \begin{array}{l} a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n} = b _ {1}, \\ a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n} = b _ {2}, \\ \dots \dots \dots \dots \\ a _ {n 1} x _ {1} + a _ {n 2} x _ {2} + \dots + a _ {n n} x _ {n} = b _ {n} \end{array} \right. \tag {9}
$$

它的解可以用  $n$  阶行列式表示，即有

克拉默法则 如果线性方程组（9）的系数矩阵  $A$  的行列式不等于零，即

$$
| A | = \left| \begin{array}{c c c} a _ {1 1} & \dots & a _ {1 n} \\ \vdots & & \vdots \\ a _ {n 1} & \dots & a _ {n n} \end{array} \right| \neq 0,
$$

那么，方程组（9）有惟一解

$$
x _ {1} = \frac {\left| A _ {1} \right|}{\left| A \right|}, \quad x _ {2} = \frac {\left| A _ {2} \right|}{\left| A \right|}, \dots , \quad x _ {n} = \frac {\left| A _ {n} \right|}{\left| A \right|},
$$

其中  $A_{j}$ $(j = 1,2,\dots ,n)$  是把系数矩阵  $A$  中第  $j$  列的元素用方程组右端的常数项代替后所得到的  $n$  阶矩阵，即

$$
\boldsymbol {A} _ {j} = \left( \begin{array}{c c c c c c c} a _ {1 1} & \dots & a _ {1, j - 1} & b _ {1} & a _ {1, j + 1} & \dots & a _ {1 n} \\ \vdots & & \vdots & \vdots & \vdots & & \vdots \\ a _ {n 1} & \dots & a _ {n, j - 1} & b _ {n} & a _ {n, j + 1} & \dots & a _ {n n} \end{array} \right).
$$

证 把方程组(9)写成矩阵方程

$$
A x = b,
$$

这里  $A = (a_{ij})_{n\times n}$  为  $n$  阶矩阵，因  $|A|\neq 0$  ，故  $A^{-1}$  存在

令  $x = A^{-1}b$  ，有

$$
A x = A A ^ {- 1} b = b,
$$

表明  $x = A^{-1}b$  是方程组（9）的解向量

由  $Ax = b$  ，有  $A^{-1}Ax = A^{-1}b$  ，即  $x = A^{-1}b$  ，根据逆矩阵的惟一性，知  $x = A^{-1}b$  是方程组(9)的惟一的解向量.

由逆矩阵公式  $A^{-1} = \frac{1}{|A|} A^{*}$  ，有  $x = A^{-1}b = \frac{1}{|A|} A^{*}b$  ，即

$$
\left( \begin{array}{l} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right) = \frac {1}{| A |} \left( \begin{array}{c c c c} A _ {1 1} & A _ {2 1} & \dots & A _ {n 1} \\ A _ {1 2} & A _ {2 2} & \dots & A _ {n 2} \\ \vdots & \vdots & & \vdots \\ A _ {1 n} & A _ {2 n} & \dots & A _ {n n} \end{array} \right) \left( \begin{array}{l} b _ {1} \\ b _ {2} \\ \vdots \\ b _ {n} \end{array} \right) = \frac {1}{| A |} \left( \begin{array}{c} b _ {1} A _ {1 1} + b _ {2} A _ {2 1} + \dots + b _ {n} A _ {n 1} \\ b _ {1} A _ {1 2} + b _ {2} A _ {2 2} + \dots + b _ {n} A _ {n 2} \\ \vdots \\ b _ {1} A _ {1 n} + b _ {2} A _ {2 n} + \dots + b _ {n} A _ {n n} \end{array} \right),
$$

亦即

$$
x _ {j} = \frac {1}{| A |} \left(b _ {1} A _ {1 j} + b _ {2} A _ {2 j} + \dots + b _ {n} A _ {n j}\right) = \frac {1}{| A |} | A _ {j} | \quad (j = 1, 2, \dots , n). \quad \text {证 毕}
$$

克拉默法则可视为行列式的一个应用，而所给出的证明又可看作逆矩阵的一个应用。它解决的是方程个数与未知数个数相等并且系数行列式不等于零的线性方程组。所以它既是第1章例1中用二阶行列式求解方程组的推广，又是下一章中求解一般线性方程组的一个特殊的情形。

例16 分别用克拉默法则和逆矩阵方法求解线性方程组

$$
\left\{ \begin{array}{l} x _ {1} - x _ {2} - x _ {3} = 2, \\ 2 x _ {1} - x _ {2} - 3 x _ {3} = 1, \\ 3 x _ {1} + 2 x _ {2} - 5 x _ {3} = 0. \end{array} \right.
$$

解（1）用克拉默法则

因方程组的系数矩阵的行列式  $|\mathbf{A}| = \begin{vmatrix} 1 & -1 & -1\\ 2 & -1 & -3\\ 3 & 2 & -5 \end{vmatrix} = 3\neq 0$  ，由克拉默法则，

它有惟一解，并且

$$
\begin{array}{l} x _ {1} = \frac {1}{| A |} \left| \begin{array}{c c c} 2 & - 1 & - 1 \\ 1 & - 1 & - 3 \\ 0 & 2 & - 5 \end{array} \right| \stackrel {r _ {1} \leftrightarrow r _ {2}} {=} - \frac {1}{3} \left| \begin{array}{c c c} 1 & - 1 & - 3 \\ 2 & - 1 & - 1 \\ 0 & 2 & - 5 \end{array} \right| \stackrel {r _ {2} - 2 r _ {1}} {=} - \frac {1}{3} \left| \begin{array}{c c c} 1 & - 1 & - 3 \\ 0 & 1 & 5 \\ 0 & 0 & - 1 5 \end{array} \right| = 5; \\ x _ {2} = \frac {1}{| A |} \left| \begin{array}{l l l} 1 & 2 & - 1 \\ 2 & 1 & - 3 \\ 3 & 0 & - 5 \end{array} \right| \frac {r _ {2} - 2 r _ {1}}{r _ {3} - 3 r _ {1}} \frac {1}{3} \left| \begin{array}{l l l} 1 & 2 & - 1 \\ 0 & - 3 & - 1 \\ 0 & - 6 & - 2 \end{array} \right| = 0; \\ x _ {3} = \frac {1}{| A |} \left| \begin{array}{l l l} 1 & - 1 & 2 \\ 2 & - 1 & 1 \\ 3 & 2 & 0 \end{array} \right| \frac {r _ {2} - 2 r _ {1}}{r _ {3} - 3 r _ {1}} \frac {1}{3} \left| \begin{array}{l l l} 1 & - 1 & 2 \\ 0 & 1 & - 3 \\ 0 & 5 & - 6 \end{array} \right| = \frac {1}{3} \left| \begin{array}{l l} 1 & - 3 \\ 5 & - 6 \end{array} \right| = 3. \\ \end{array}
$$

# (2) 用逆矩阵方法

因  $|A| = 3 \neq 0$  ，故  $A$  可逆，于是

$$
\begin{array}{l} \boldsymbol {x} = \boldsymbol {A} ^ {- 1} \boldsymbol {b} \\ = \left( \begin{array}{r r r} 1 & - 1 & - 1 \\ 2 & - 1 & - 3 \\ 3 & 2 & - 5 \end{array} \right) ^ {- 1} \left( \begin{array}{l} 2 \\ 1 \\ 0 \end{array} \right) = \frac {1}{3} \left( \begin{array}{r r r} 1 1 & - 7 & 2 \\ 1 & - 2 & 1 \\ 7 & - 5 & 1 \end{array} \right) \left( \begin{array}{l} 2 \\ 1 \\ 0 \end{array} \right) = \frac {1}{3} \left( \begin{array}{l} 1 5 \\ 0 \\ 9 \end{array} \right) = \left( \begin{array}{l} 5 \\ 0 \\ 3 \end{array} \right), \\ \end{array}
$$

即有

$$
\left\{ \begin{array}{l} x _ {1} = 5, \\ x _ {2} = 0, \\ x _ {3} = 3. \end{array} \right.
$$

# § 5 矩阵分块法

对于行数和列数较高的矩阵  $A$  ，运算时常采用分块法，使大矩阵的运算化成小矩阵的运算.将矩阵  $A$  用若干条纵线和横线分成许多个小矩阵，每一个小矩阵称为  $A$  的子块，以子块为元素的形式上的矩阵称为分块矩阵

例如将  $3 \times 4$  矩阵

$$
\boldsymbol {A} = \left( \begin{array}{l l l l} a _ {1 1} & a _ {1 2} & a _ {1 3} & a _ {1 4} \\ a _ {2 1} & a _ {2 2} & a _ {2 3} & a _ {2 4} \\ a _ {3 1} & a _ {3 2} & a _ {3 3} & a _ {3 4} \end{array} \right)
$$

分成子块的分法很多，下面举出三种分块形式：

（i）  $\left( \begin{array}{lll}a_{11} & a_{12} & a_{13} & a_{14}\\ a_{21} & a_{22} & a_{23} & a_{24}\\ \dots \dots \dots \dots \dots \dots \dots \\ a_{31} & a_{32} & a_{33} & a_{34} \end{array} \right),$  （ii）  $\left( \begin{array}{lll}a_{11} & a_{12} & a_{13} & a_{14}\\ a_{21} & a_{22} & a_{23} & a_{24}\\ \dots \dots \dots \dots \dots \dots \dots \\ a_{31} & a_{32} & a_{33} & a_{34} \end{\array} \right),$

（iii）  $\begin{pmatrix} a_{11} & a_{12} & a_{13} & a_{14}\\ a_{21} & a_{22} & a_{23} & a_{24}\\ a_{31} & a_{32} & a_{33} & a_{34} \end{pmatrix} .$

分法（i）可记为

$$
\boldsymbol {A} = \left( \begin{array}{l l} \boldsymbol {A} _ {1 1} & \boldsymbol {A} _ {1 2} \\ \boldsymbol {A} _ {2 1} & \boldsymbol {A} _ {2 2} \end{array} \right),
$$

其中

$$
\boldsymbol {A} _ {1 1} = \left( \begin{array}{l l} a _ {1 1} & a _ {1 2} \\ a _ {2 1} & a _ {2 2} \end{array} \right), \boldsymbol {A} _ {1 2} = \left( \begin{array}{l l} a _ {1 3} & a _ {1 4} \\ a _ {2 3} & a _ {2 4} \end{array} \right), \boldsymbol {A} _ {2 1} = \left(a _ {3 1}, a _ {3 2}\right), \boldsymbol {A} _ {2 2} = \left(a _ {3 3}, a _ {3 4}\right),
$$

即  $A_{11}, A_{12}, A_{21}, A_{22}$  为  $A$  的子块，而  $A$  形式上成为以这些子块为元的分块矩阵. 分法 (ii) 及 (iii) 的分块矩阵请读者写出.

本章第2节证明公式  $|AB| = |A||B|$  时出现的矩阵  $\left( \begin{array}{cc}A & O\\ -E & B \end{array} \right)$  及 $\left( \begin{array}{ll}A & AB\\ -E & O \end{array} \right)$  正是分块矩阵，在那里是把四个矩阵拼成一个大矩阵，这与把大矩阵分成多个小矩阵是同一个概念的两个方面.

分块矩阵的运算规则与普通矩阵的运算规则相类似，分别说明如下：

（i）设矩阵  $A$  与  $\pmb{B}$  的行数相同、列数相同，采用相同的分块法，有

$$
\boldsymbol {A} = \left( \begin{array}{c c c} \boldsymbol {A} _ {1 1} & \dots & \boldsymbol {A} _ {1 r} \\ \vdots & & \vdots \\ \boldsymbol {A} _ {s 1} & \dots & \boldsymbol {A} _ {s r} \end{array} \right), \boldsymbol {B} = \left( \begin{array}{c c c} \boldsymbol {B} _ {1 1} & \dots & \boldsymbol {B} _ {1 r} \\ \vdots & & \vdots \\ \boldsymbol {B} _ {s 1} & \dots & \boldsymbol {B} _ {s r} \end{array} \right),
$$

其中  $A_{ij}$  与  $\pmb{B}_{ij}$  的行数相同、列数相同，那么

$$
\boldsymbol {A} + \boldsymbol {B} = \left( \begin{array}{c c c} \boldsymbol {A} _ {1 1} + \boldsymbol {B} _ {1 1} & \dots & \boldsymbol {A} _ {1 r} + \boldsymbol {B} _ {1 r} \\ \vdots & & \vdots \\ \boldsymbol {A} _ {s 1} + \boldsymbol {B} _ {s 1} & \dots & \boldsymbol {A} _ {s r} + \boldsymbol {B} _ {s r} \end{array} \right).
$$

（ii）设  $A = \begin{pmatrix} A_{11} & \dots & A_{1r} \\ \vdots & & \vdots \\ A_{s1} & \dots & A_{sr} \end{pmatrix}, \lambda$  为数，那么

$$
\lambda A = \left( \begin{array}{c c c} \lambda A _ {1 1} & \dots & \lambda A _ {1 r} \\ \vdots & & \vdots \\ \lambda A _ {s 1} & \dots & \lambda A _ {s r} \end{array} \right).
$$

（iii）设  $\mathbf{A}$  为  $m\times l$  矩阵，  $\pmb{B}$  为  $l\times n$  矩阵，分块成

$$
A = \left( \begin{array}{c c c} A _ {1 1} & \dots & A _ {1 t} \\ \vdots & & \vdots \\ A _ {s 1} & \dots & A _ {s t} \end{array} \right), B = \left( \begin{array}{c c c} B _ {1 1} & \dots & B _ {1 r} \\ \vdots & & \vdots \\ B _ {s 1} & \dots & B _ {t r} \end{array} \right),
$$

其中  $A_{i1}, A_{i2}, \dots, A_{it}$  的列数分别等于  $B_{1j}, B_{2j}, \dots, B_{tj}$  的行数，那么

$$
A B = \left( \begin{array}{c c c} C _ {1 1} & \dots & C _ {1 r} \\ \vdots & & \vdots \\ C _ {s 1} & \dots & C _ {s r} \end{array} \right),
$$

其中

$$
C _ {i} = \sum_ {k = 1} ^ {t} A _ {i k} B _ {k j} \quad (i = 1, \dots , s; j = 1, \dots , r).
$$

例17 设

$$
\boldsymbol {A} = \left( \begin{array}{r r r r} 1 & 0 & 0 & 0 \\ 0 & 1 & 0 & 0 \\ - 1 & 2 & 1 & 0 \\ 1 & 1 & 0 & 1 \end{array} \right), \quad \boldsymbol {B} = \left( \begin{array}{r r r r} 1 & 0 & 1 & 0 \\ - 1 & 2 & 0 & 1 \\ 1 & 0 & 4 & 1 \\ - 1 & - 1 & 2 & 0 \end{array} \right),
$$

求  $AB$

解 把  $A, B$  分块成

$$
\begin{array}{l} \boldsymbol {A} = \left( \begin{array}{c c c c} 1 & 0 & 0 & 0 \\ 0 & 1 & 0 & 0 \\ \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \\ - 1 & 2 & 1 & 0 \\ 1 & 1 & 0 & 1 \end{array} \right) = \left( \begin{array}{c c} E & O \\ A _ {1} & E \end{array} \right), \\ \boldsymbol {B} = \left( \begin{array}{c c c c} 1 & 0 & 1 & 0 \\ - 1 & 2 & 0 & 1 \\ \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \\ 1 & 0 & 4 & 1 \\ - 1 & - 1 & 2 & 0 \end{array} \right) = \left( \begin{array}{c c} \boldsymbol {B} _ {1 1} & \boldsymbol {E} \\ \boldsymbol {B} _ {2 1} & \boldsymbol {B} _ {2 2} \end{array} \right), \\ \end{array}
$$

则

$$
A B = \left( \begin{array}{l l} E & O \\ A _ {1} & E \end{array} \right) \left( \begin{array}{l l} B _ {1 1} & E \\ B _ {2 1} & B _ {2 2} \end{array} \right) = \left( \begin{array}{l l} B _ {1 1} & E \\ A _ {1} B _ {1 1} + B _ {2 1} & A _ {1} + B _ {2 2} \end{array} \right),
$$

而

$$
\begin{array}{l} A _ {1} B _ {1 1} + B _ {2 1} = \left( \begin{array}{c c} - 1 & 2 \\ 1 & 1 \end{array} \right) \left( \begin{array}{c c} 1 & 0 \\ - 1 & 2 \end{array} \right) + \left( \begin{array}{c c} 1 & 0 \\ - 1 & - 1 \end{array} \right) \\ = \left( \begin{array}{c c} - 3 & 4 \\ 0 & 2 \end{array} \right) + \left( \begin{array}{c c} 1 & 0 \\ - 1 & - 1 \end{array} \right) = \left( \begin{array}{c c} - 2 & 4 \\ - 1 & 1 \end{array} \right), \\ \end{array}
$$

$$
\boldsymbol {A} _ {1} + \boldsymbol {B} _ {2 2} = \left( \begin{array}{c c} - 1 & 2 \\ 1 & 1 \end{array} \right) + \left( \begin{array}{l l} 4 & 1 \\ 2 & 0 \end{array} \right) = \left( \begin{array}{c c} 3 & 3 \\ 3 & 1 \end{array} \right),
$$

于是

$$
\boldsymbol {A} \boldsymbol {B} = \left( \begin{array}{r r r r} 1 & 0 & 1 & 0 \\ - 1 & 2 & 0 & 1 \\ \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \dots \\ - 2 & 4 & 3 & 3 \\ - 1 & 1 & 3 & 1 \end{array} \right).
$$

（iv）设  $A = \begin{pmatrix} A_{11} & \dots & A_{1r} \\ \vdots & & \vdots \\ A_{s1} & \dots & A_{sr} \end{pmatrix}$ ，则  $A^{\mathrm{T}} = \begin{pmatrix} A_{11}^{\mathrm{T}} & \dots & A_{s1}^{\mathrm{T}} \\ \vdots & & \vdots \\ A_{1r}^{\mathrm{T}} & \dots & A_{sr}^{\mathrm{T}} \end{pmatrix}$ .

（v）设  $A$  为  $n$  阶方阵，若  $A$  的分块矩阵只有在对角线上有非零子块，其余子块都为零矩阵，且在对角线上的子块都是方阵，即

$$
A = \left( \begin{array}{c c c} A _ {1} & & O \\ & A _ {2} \\ & \ddots \\ O & & A _ {s} \end{array} \right),
$$

其中  $A_{i}$ $(i = 1,2,\dots ,s)$  都是方阵，那么称  $A$  为分块对角矩阵

分块对角矩阵的行列式具有下述性质

$$
| A | = | A _ {1} | | A _ {2} | \dots | A _ {s} |.
$$

由此性质可知，若  $|A_i| \neq 0 (i = 1,2,\dots,s)$ ，则  $|A| \neq 0$ ，并有

$$
A ^ {- 1} = \left( \begin{array}{c c c} A _ {1} ^ {- 1} & & O \\ & A _ {2} ^ {- 1} \\ & \ddots & \\ O & & A _ {s} ^ {- 1} \end{array} \right).
$$

例18 设  $A = \begin{pmatrix} 5 & 0 & 0 \\ 0 & 3 & 1 \\ 0 & 2 & 1 \end{pmatrix}$ , 求  $A^{-1}$ .

解因

$$
\boldsymbol {A} = \left( \begin{array}{c c c} 5 & 0 & 0 \\ \vdots & \vdots & \vdots \\ 0 & 3 & 1 \\ 0 & 2 & 1 \end{array} \right) = \left( \begin{array}{c c} \boldsymbol {A} _ {1} & \boldsymbol {O} \\ \boldsymbol {O} & \boldsymbol {A} _ {2} \end{array} \right),
$$

$$
\boldsymbol {A} _ {1} = (5), \boldsymbol {A} _ {1} ^ {- 1} = \left(\frac {1}{5}\right); \boldsymbol {A} _ {2} = \left( \begin{array}{l l} 3 & 1 \\ 2 & 1 \end{array} \right), \boldsymbol {A} _ {2} ^ {- 1} = \left( \begin{array}{l l} 1 & - 1 \\ - 2 & 3 \end{array} \right),
$$

所以

$$
\boldsymbol {A} ^ {- 1} = \left( \begin{array}{c c c} \frac {1}{5} & 0 & 0 \\ \hline 0 & 1 & - 1 \\ 0 & - 2 & 3 \end{array} \right).
$$

对矩阵分块时，有两种分块法应予特别重视，这就是按列分块和按行分块.  $m\times n$  矩阵  $\mathbf{A}$  有  $n$  列，称为矩阵  $\mathbf{A}$  的  $n$  个列向量，若第  $j$  列记作

$$
\boldsymbol {a} _ {j} = \left( \begin{array}{c} a _ {1 j} \\ a _ {2 j} \\ \vdots \\ a _ {m j} \end{array} \right),
$$

则  $A$  可按列分块为

$$
A = \left(a _ {1}, a _ {2}, \dots , a _ {n}\right);
$$

$m \times n$  矩阵  $A$  有  $m$  行, 称为矩阵  $A$  的  $m$  个行向量. 若第  $i$  行记作

$$
\boldsymbol {\alpha} _ {i} ^ {\mathrm {T}} = \left(a _ {i 1}, a _ {i 2}, \dots , a _ {i n}\right) ①,
$$

则  $A$  可按行分块为

$$
\boldsymbol {A} = \left( \begin{array}{c} \boldsymbol {\alpha} _ {1} ^ {\mathrm {T}} \\ \boldsymbol {\alpha} _ {2} ^ {\mathrm {T}} \\ \vdots \\ \boldsymbol {\alpha} _ {m} ^ {\mathrm {T}} \end{array} \right).
$$

对于矩阵  $A = (a_{ij})_{m\times s}$  与矩阵  $\pmb {B} = (b_{ij})_{s\times n}$  的乘积矩阵  $AB = C = (c_{ij})_{m\times n}$  ，若把  $\mathbf{A}$  按行分成  $m$  块，把  $\pmb{B}$  按列分成  $n$  块，便有

$$
\boldsymbol {A} \boldsymbol {B} = \left( \begin{array}{c} \boldsymbol {\alpha} _ {1} ^ {\mathrm {T}} \\ \boldsymbol {\alpha} _ {2} ^ {\mathrm {T}} \\ \vdots \\ \boldsymbol {\alpha} _ {m} ^ {\mathrm {T}} \end{array} \right) (\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}, \dots , \boldsymbol {b} _ {n}) = \left( \begin{array}{c c c c} \boldsymbol {\alpha} _ {1} ^ {\mathrm {T}} \boldsymbol {b} _ {1} & \boldsymbol {\alpha} _ {1} ^ {\mathrm {T}} \boldsymbol {b} _ {2} & \dots & \boldsymbol {\alpha} _ {1} ^ {\mathrm {T}} \boldsymbol {b} _ {n} \\ \boldsymbol {\alpha} _ {2} ^ {\mathrm {T}} \boldsymbol {b} _ {1} & \boldsymbol {\alpha} _ {2} ^ {\mathrm {T}} \boldsymbol {b} _ {2} & \dots & \boldsymbol {\alpha} _ {2} ^ {\mathrm {T}} \boldsymbol {b} _ {n} \\ \vdots & \vdots & & \vdots \\ \boldsymbol {\alpha} _ {m} ^ {\mathrm {T}} \boldsymbol {b} _ {1} & \boldsymbol {\alpha} _ {m} ^ {\mathrm {T}} \boldsymbol {b} _ {2} & \dots & \boldsymbol {\alpha} _ {m} ^ {\mathrm {T}} \boldsymbol {b} _ {n} \end{array} \right) = (c _ {i j}) _ {m \times n},
$$

其中

$$
c _ {i j} = \boldsymbol {\alpha} _ {i} ^ {\mathrm {T}} \boldsymbol {b} _ {j} = (a _ {i 1}, a _ {i 2}, \dots , a _ {i s}) \left( \begin{array}{l} b _ {1 j} \\ b _ {2 j} \\ \vdots \\ b _ {s j} \end{array} \right) = \sum_ {k = 1} ^ {s} a _ {i k} b _ {k j},
$$

由此可进一步领会矩阵相乘的定义.

例19 证明矩阵  $A = O$  的充分必要条件是方阵  $A^{\mathrm{T}}A = O$ .

证条件的必要性是显然的，下面证明条件的充分性

设  $A = (a_{ij})_{m\times n}$  ，把  $\pmb{A}$  按列分块为  $A = (a_{1},a_{2},\dots ,a_{n})$  ，则

$$
\boldsymbol {A} ^ {\mathrm {T}} \boldsymbol {A} = \left( \begin{array}{c} \boldsymbol {a} _ {1} ^ {\mathrm {T}} \\ \boldsymbol {a} _ {2} ^ {\mathrm {T}} \\ \vdots \\ \boldsymbol {a} _ {n} ^ {\mathrm {T}} \end{array} \right) (\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \dots , \boldsymbol {a} _ {n}) = \left( \begin{array}{c c c c} \boldsymbol {a} _ {1} ^ {\mathrm {T}} \boldsymbol {a} _ {1} & \boldsymbol {a} _ {1} ^ {\mathrm {T}} \boldsymbol {a} _ {2} & \dots & \boldsymbol {a} _ {1} ^ {\mathrm {T}} \boldsymbol {a} _ {n} \\ \boldsymbol {a} _ {2} ^ {\mathrm {T}} \boldsymbol {a} _ {1} & \boldsymbol {a} _ {2} ^ {\mathrm {T}} \boldsymbol {a} _ {2} & \dots & \boldsymbol {a} _ {2} ^ {\mathrm {T}} \boldsymbol {a} _ {n} \\ \vdots & \vdots & & \vdots \\ \boldsymbol {a} _ {n} ^ {\mathrm {T}} \boldsymbol {a} _ {1} & \boldsymbol {a} _ {n} ^ {\mathrm {T}} \boldsymbol {a} _ {2} & \dots & \boldsymbol {a} _ {n} ^ {\mathrm {T}} \boldsymbol {a} _ {n} \end{array} \right),
$$

即  $A^{\mathrm{T}}A$  的  $(i,j)$  元为  $a_{i}^{\mathrm{T}}a_{j}$ ，因  $A^{\mathrm{T}}A = O$ ，故

$$
\boldsymbol {a} _ {i} ^ {\mathrm {T}} \boldsymbol {a} _ {j} = 0 (i, j = 1, 2, \dots , n),
$$

特殊地，有

$$
\boldsymbol {a} _ {j} ^ {\mathrm {T}} \boldsymbol {a} _ {j} = 0 (j = 1, 2, \dots , n),
$$

而

$$
\boldsymbol {a} _ {j} ^ {\mathrm {T}} \boldsymbol {a} _ {j} = \left(a _ {1 j}, a _ {2 j}, \dots , a _ {m j}\right) \left( \begin{array}{c} a _ {1 j} \\ a _ {2 j} \\ \vdots \\ a _ {m j} \end{array} \right) = a _ {1 j} ^ {2} + a _ {2 j} ^ {2} + \dots + a _ {m j} ^ {2},
$$

由  $a_{1j}^{2} + a_{2j}^{2} + \dots +a_{mj}^{2} = 0$  ，（因  $a_{ij}$  为实数）得

$$
a _ {1 j} = a _ {2 j} = \dots = a _ {m j} = 0 (j = 1, 2, \dots , n),
$$

即

$$
\boldsymbol {A} = \boldsymbol {O}.
$$

证毕

本例阐明了矩阵  $A$  与方阵  $A^{\mathrm{T}}A$  之间的一种关系. 特别地, 当  $A = a$  为列向量时, 由于  $a^{\mathrm{T}}a$  为  $1 \times 1$  矩阵, 即  $a^{\mathrm{T}}a$  是一个数, 这时, 本例的结论可叙述为: 列向量  $a = 0$  的充分必要条件是  $a^{\mathrm{T}}a = 0$ .

利用矩阵的按列（按行）分块，还可以给出线性方程组的另一矩阵表示形式.

重新回到线性方程组

$$
\left\{ \begin{array}{l} a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n} = b _ {1}, \\ a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n} = b _ {2}, \\ \dots \dots \dots \dots \\ a _ {m 1} x _ {1} + a _ {m 2} x _ {2} + \dots + a _ {m n} x _ {n} = b _ {m}, \end{array} \right. \tag {1}
$$

它的矩阵乘积形式为

$$
A _ {m \times n} x _ {n \times 1} = b _ {m \times 1}. \tag {1'}
$$

上式中，把  $A$  按列分块，把  $\pmb{x}$  按行分块，由分块矩阵的乘法有

$$
\left(a _ {1}, a _ {2}, \dots , a _ {n}\right) \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right) = b,
$$

即

$$
x _ {1} \boldsymbol {a} _ {1} + x _ {2} \boldsymbol {a} _ {2} + \dots + x _ {n} \boldsymbol {a} _ {n} = \boldsymbol {b}. \tag {10}
$$

其实把方程组（1）表成

$$
\left( \begin{array}{c} a _ {1 1} \\ a _ {2 1} \\ \vdots \\ a _ {m - 1} \end{array} \right) x _ {1} + \left( \begin{array}{c} a _ {1 2} \\ a _ {2 2} \\ \vdots \\ a _ {m 2} \end{array} \right) x _ {2} + \dots + \left( \begin{array}{c} a _ {1 n} \\ a _ {2 n} \\ \vdots \\ a _ {m n} \end{array} \right) x _ {n} = \left( \begin{array}{c} b _ {1} \\ b _ {2} \\ \vdots \\ b _ {m} \end{array} \right)
$$

也即是（10）式

（1）、  $(1^{\prime})$  和（10）是线性方程组（1）的各种变形.今后，它们与（1）将混同使用而不加区分，并都称为线性方程组或线性方程.解与解向量亦不加区别

# 习题二

1. 计算下列乘积：

(1)  $\left( \begin{array}{rrr}4 & 3 & 1\\ 1 & -2 & 3\\ 5 & 7 & 0 \end{array} \right)\left( \begin{array}{l}7\\ 2\\ 1 \end{array} \right);$

(3)  $\begin{pmatrix} 2 \\ 1 \\ 3 \end{pmatrix} (-1, 2)$ ;

(2）  $(1,2,3)\left( \begin{array}{l}3\\ 2\\ 1 \end{array} \right);$

(4)  $\left( \begin{array}{rrrr}2 & 1 & 4 & 0\\ 1 & -1 & 3 & 4 \end{array} \right)\left( \begin{array}{rrr}1 & 3 & 1\\ 0 & -1 & 2\\ 1 & -3 & 1\\ 4 & 0 & -2 \end{array} \right);$

(5)  $(x_{1}, x_{2}, x_{3})\left( \begin{array}{ccc}a_{11} & a_{12} & a_{13}\\ a_{12} & a_{22} & a_{23}\\ a_{13} & a_{23} & a_{33} \end{array} \right)\left( \begin{array}{c}x_{1}\\ x_{2}\\ x_{3} \end{array} \right).$

2. 设  $A = \begin{pmatrix} 1 & 1 & 1 \\ 1 & 1 & -1 \\ 1 & -1 & 1 \end{pmatrix}, B = \begin{pmatrix} 1 & 2 & 3 \\ -1 & -2 & 4 \\ 0 & 5 & 1 \end{pmatrix}$ ,

求  $3AB - 2A$  及  $A^{\top}B$ .

3. 已知两个线性变换

$$
\left\{ \begin{array}{l} x _ {1} = 2 y _ {1} + y _ {3}, \\ x _ {2} = - 2 y _ {1} + 3 y _ {2} + 2 y _ {3}, \\ x _ {3} = 4 y _ {1} + y _ {2} + 5 y _ {3}, \end{array} \right. \quad \left\{ \begin{array}{l} y _ {1} = - 3 z _ {1} + z _ {2}, \\ y _ {2} = 2 z _ {1} + z _ {3}, \\ y _ {3} = - z _ {2} + 3 z _ {3}, \end{array} \right.
$$

求从  $z_{1}, z_{2}, z_{3}$  到  $x_{1}, x_{2}, x_{3}$  的线性变换.

4.设  $A = \left( \begin{array}{ll}1 & 2\\ 1 & 3 \end{array} \right),B = \left( \begin{array}{ll}1 & 0\\ 1 & 2 \end{array} \right)$  ，问：

（1）  $AB = BA$  吗？

（2）  $(A + B)^{2} = A^{2} + 2AB + B^{2}$  吗？

（3）  $(A + B)(A - B) = A^2 -B^2$  吗？

5. 举反例说明下列命题是错误的：

（1）若  $A^2 = O$  ，则  $A = O$

（2）若  $A^2 = A$  ，则  $A = O$  或  $A = E$

（3）若  $AX = AY$  ，且  $A\neq 0$  ，则  $X = Y.$

6.（1）设  $A = \left( \begin{array}{ll}1 & 0\\ \lambda & 1 \end{array} \right)$  ，求  $A^2,A^3,\dots ,A^k$  ：（2）设  $A = \left( \begin{array}{lll}\lambda & 1 & 0\\ 0 & \lambda & 1\\ 0 & 0 & \lambda \end{array} \right)$  ，求  $A^4$

7.（1）设  $A = \begin{pmatrix} 3 & 1 \\ 1 & -3 \end{pmatrix}$ ，求  $A^{50}$  和  $A^{51}$ ；

（2）设  $a = \begin{pmatrix} 2 \\ 1 \\ -3 \end{pmatrix}, b = \begin{pmatrix} 1 \\ 2 \\ 4 \end{pmatrix}, A = ab^{\mathrm{T}}$  求  $A^{100}$

8.（1）设  $A, B$  为  $n$  阶矩阵，且  $A$  为对称矩阵，证明  $B^{\mathrm{T}}AB$  也是对称矩阵；

（2）设  $A, B$  都是  $n$  阶对称矩阵，证明  $AB$  是对称矩阵的充分必要条件是  $AB = BA$ .

9. 求下列矩阵的逆矩阵：

(1)  $\left( \begin{array}{ll}1 & 2\\ 2 & 5 \end{array} \right)$

(2)  $\left( \begin{array}{ccc}\cos \theta & -\sin \theta \\ \sin \theta & \cos \theta \end{array} \right)$

(3)  $\left( \begin{array}{rrr}1 & 2 & -1\\ 3 & 4 & -2\\ 5 & -4 & 1 \end{array} \right);$

(4)  $\left( \begin{array}{ccc}a_{1} & & 0\\ & a_{2} & \\ & & \ddots \\ 0 & & & a_{n} \end{array} \right)$  （  $a_1a_2\dots a_n\neq 0$

10. 已知线性变换

$$
\left\{ \begin{array}{l} x _ {1} = 2 y _ {1} + 2 y _ {2} + y _ {3}, \\ x _ {2} = 3 y _ {1} + y _ {2} + 5 y _ {3}, \\ x _ {3} = 3 y _ {1} + 2 y _ {2} + 3 y _ {3}, \end{array} \right.
$$

求从变量  $x_{1}, x_{2}, x_{3}$  到变量  $y_{1}, y_{2}, y_{3}$  的线性变换.

11. 设  $J$  是元素全为 1 的  $n (\geqslant 2)$  阶方阵. 证明  $E - J$  是可逆方阵, 且  $(E - J)^{-1} = E - \frac{1}{n - 1} J$ , 这里  $E$  是与  $J$  同阶的单位矩阵.

12. 设  $A^k = O$  （ $k$  为正整数），证明

$$
(E - A) ^ {- 1} = E + A + A ^ {2} + \dots + A ^ {k - 1}.
$$

13. 设方阵  $A$  满足  $A^2 - A - 2E = O$ , 证明  $A$  及  $A + 2E$  都可逆, 并求  $A^{-1}$  及  $(A + 2E)^{-1}$ .

14. 解下列矩阵方程：

(1)  $\left( \begin{array}{ll}2 & 5\\ 1 & 3 \end{array} \right)X = \left( \begin{array}{ll}4 & -6\\ 2 & 1 \end{array} \right);$

(2)  $X\left( \begin{array}{rrr}2 & 1 & -1\\ 2 & 1 & 0\\ 1 & -1 & 1 \end{array} \right) = \left( \begin{array}{rrr}1 & -1 & 3\\ 4 & 3 & 2 \end{array} \right);$

(3)  $\left( \begin{array}{rr}1 & 4\\ -1 & 2 \end{array} \right)X\left( \begin{array}{rr}2 & 0\\ -1 & 1 \end{array} \right) = \left( \begin{array}{rr}3 & 1\\ 0 & -1 \end{array} \right)$

(4)  $AXB = C$  ，其中  $A = \begin{pmatrix} 2 & 1 \\ 5 & 4 \end{pmatrix}$ ,  $B = \begin{pmatrix} 1 & 3 & 3 \\ 1 & 4 & 3 \\ 1 & 3 & 4 \end{pmatrix}$ ,  $C = \begin{pmatrix} 1 & 0 & -1 \\ 1 & -2 & 0 \end{pmatrix}$ .

15. 分别应用克拉默法则和逆矩阵解下列线性方程组：

(1)  $\left\{ \begin{array}{l} x_{1} + 2x_{2} + 3x_{3} = 1, \\ 2x_{1} + 2x_{2} + 5x_{3} = 2, \\ 3x_{1} + 5x_{2} + x_{3} = 3; \end{array} \right.$

(2)  $\left\{ \begin{array}{l} x_{1} + x_{2} + x_{3} = 2, \\ x_{1} + 2x_{2} + 4x_{3} = 3, \\ x_{1} + 3x_{2} + 9x_{3} = 5. \end{array} \right.$

16. 设  $A$  为3阶矩阵， $|A| = \frac{1}{2}$ ，求  $\left|(2A)^{-1} - 5A^{*}\right|$

17.设  $A = \left( \begin{array}{rrr}0 & 3 & 3\\ 1 & 1 & 0\\ -1 & 2 & 3 \end{array} \right),AB = A + 2B$  ，求  $B$

18. 设  $A = \begin{pmatrix} 1 & 0 & 1 \\ 0 & 2 & 0 \\ 1 & 0 & 1 \end{pmatrix}$ , 且  $AB + E = A^2 + B$ , 求  $B$ .

19. 设  $A = \mathrm{diag}(1, -2, 1), A^*BA = 2BA - 8E$ ，求  $B$ .

20. 已知矩阵  $\mathbf{A}$  的伴随矩阵  $A^{*} = \mathrm{diag}(1, 1, 1, 8)$ ，且  $ABA^{-1} = BA^{-1} + 3E$ ，求  $B$ .

21. 设  $P^{-1}AP = A$ ，其中  $P=\left(\begin{array}{cc}-1&-4\\1&1\end{array}\right),A=\left(\begin{array}{cc}-1&0\\0&2\end{array}\right)$ ，求  $A^{11}$

22. 设  $AP = PA$ ，其中

$$
P = \left( \begin{array}{c c c} {1} & {1} & {1} \\ {1} & {0} & {- 2} \\ {1} & {- 1} & {1} \end{array} \right), A = \left( \begin{array}{c c c} {- 1} & & \\ & {1} & \\ & & {5} \end{array} \right), \text {求}   \varphi (A) = A ^ {8} (5 E - 6 A + A ^ {2}).
$$

23. 设矩阵  $A$  可逆，证明其伴随矩阵  $A^{*}$  也可逆，且  $(A^{*})^{-1} = (A^{-1})^{*}$ .

24. 设  $n$  阶矩阵  $\mathbf{A}$  的伴随矩阵为  $A^{*}$ , 证明:

（1）若  $|\mathbf{A}| = 0$  ，则  $|\mathbf{A}^{\star}| = 0$

(2)  $|\mathbf{A}^{*}| = |\mathbf{A}|^{n - 1}$ .

25. 计算  $\left( \begin{array}{cccc}1 & 2 & 1 & 0\\ 0 & 1 & 0 & 1\\ 0 & 0 & 2 & 1\\ 0 & 0 & 0 & 3 \end{array} \right)\left( \begin{array}{cccc}1 & 0 & 3 & 1\\ 0 & 1 & 2 & -1\\ 0 & 0 & -2 & 3\\ 0 & 0 & 0 & -3 \end{array} \right).$

26.设  $A = \left( \begin{array}{rrrr}3 & 4 & 0 & 0\\ 4 & -3 & 0 & 0\\ 0 & 0 & 2 & 0\\ 0 & 0 & 2 & 2 \end{array} \right)$  ，求  $|\pmb {A}^8 |$  及  $A^4$

27. 设  $n$  阶矩阵  $\mathbf{A}$  及  $s$  阶矩阵  $\mathbf{B}$  都可逆，求  $\begin{pmatrix} \mathbf{O} & \mathbf{A} \\ \mathbf{B} & \mathbf{O} \end{pmatrix}^{-1}$ .

28. 求下列矩阵的逆矩阵：

(1)  $\left( \begin{array}{cccc}5 & 2 & 0 & 0\\ 2 & 1 & 0 & 0\\ 0 & 0 & 8 & 3\\ 0 & 0 & 5 & 2 \end{array} \right);$

(2)  $\left( \begin{array}{lll}0 & 0 & \frac{1}{5}\\ 2 & 1 & 0\\ 4 & 3 & 0 \end{array} \right).$

# 第3章 矩阵的初等变换与线性方程组

本章先引进矩阵的初等变换，建立矩阵的秩的概念，并利用初等变换讨论矩阵的秩的性质；然后利用矩阵的秩讨论线性方程组无解、有惟一解或有无限多解的充分必要条件，并介绍用初等变换解线性方程组的方法.

# §1 矩阵的初等变换

矩阵的初等变换是矩阵的一种十分重要的运算，它在解线性方程组、求逆矩阵及矩阵理论的探讨中都可起重要的作用。为引进矩阵的初等变换，先来分析用消元法解线性方程组的例子。

引例 求解线性方程组

$$
\left\{ \begin{array}{l l} 2 x _ {1} - x _ {2} - x _ {3} + x _ {4} = 2, & ① \\ x _ {1} + x _ {2} - 2 x _ {3} + x _ {4} = 4, & ② \\ 4 x _ {1} - 6 x _ {2} + 2 x _ {3} - 2 x _ {4} = 4, & ③ \\ 3 x _ {1} + 6 x _ {2} - 9 x _ {3} + 7 x _ {4} = 9. & ④ \end{array} \right. \tag {1}
$$

解

$$
\begin{array}{l} (1) \xrightarrow [ ③ \div 2 ]{\text {①} \leftrightarrow \text {②}} \left\{ \begin{array}{l l} x _ {1} + x _ {2} - 2 x _ {3} + x _ {4} = 4, & \text {①} \\ 2 x _ {1} - x _ {2} - x _ {3} + x _ {4} = 2, & \text {②} \\ 2 x _ {1} - 3 x _ {2} + x _ {3} - x _ {4} = 2, & \text {③} \\ 3 x _ {1} + 6 x _ {2} - 9 x _ {3} + 7 x _ {4} = 9, & \text {④} \end{array} \right. (B1) \\ \xrightarrow [ 4 - 3 (1) ]{\text {②} - \text {③}} \left\{ \begin{array}{c c c} x _ {1} + x _ {2} - 2 x _ {3} + x _ {4} = & 4, & \text {①} \\ 2 x _ {2} - 2 x _ {3} + 2 x _ {4} = & 0, & \text {②} \\ - 5 x _ {2} + 5 x _ {3} - 3 x _ {4} = & - 6, & \text {③} \\ 3 x _ {2} - 3 x _ {3} + 4 x _ {4} = & - 3, & \text {④} \end{array} \right. (B_2) \\ \xrightarrow [ \text {(3) + 5 (2)} ]{\text {(2)}} \left\{ \begin{array}{c c} x _ {1} + x _ {2} - 2 x _ {3} + x _ {4} = & 4, \\ x _ {2} - x _ {3} + x _ {4} = & 0, \\ 2 x _ {4} = - 6, & 3 \\ x _ {4} = - 3, & 4 \end{array} \right. (B_3) \\ \end{array}
$$

$$
\xrightarrow [ 4 - 2 ③ ]{\text {③} \leftrightarrow \text {④}} \left\{ \begin{array}{c c} x _ {1} + x _ {2} - 2 x _ {3} + x _ {4} = & 4, \\ \quad x _ {2} - x _ {3} + x _ {4} = & 0, \\ \quad x _ {4} = - 3, \\ \quad 0 = & 0. \end{array} \right. \tag {B_4}
$$

这里， $(1) \rightarrow (B_{1})$  是为消  $x_{1}$  作准备.  $(B_{1}) \rightarrow (B_{2})$  是保留①中的  $x_{1}$ ，消去②、③、④中的  $x_{1}$ .  $(B_{2}) \rightarrow (B_{3})$  是保留②中的  $x_{2}$  并把它的系数变为1，然后消去③、④中的  $x_{2}$ ，在此同时恰好把  $x_{3}$  也消去了.  $(B_{3}) \rightarrow (B_{4})$  是消去  $x_{4}$ ，在此同时恰好把常数也消去了，得到恒等式  $0 = 0$  （若常数项不能消去，就将得到矛盾方程  $0 = 1$ ，则说明方程组无解）.至此消元完毕

$(B_{4})$  是 4 个未知数 3 个有效方程的方程组, 应有一个自由未知数, 由于方程组  $(B_{4})$  呈阶梯形, 可把每个台阶的第一个未知数 (即  $x_{1}, x_{2}, x_{4}$ ) 选为非自由未知数, 剩下的  $x_{3}$  选为自由未知数. 这样, 就只需用“回代”的方法便能求出解: 由 ③ 得  $x_{4} = -3$ ; 将  $x_{4} = -3$  代入 ②, 得  $x_{2} = x_{3} + 3$ ; 以  $x_{4} = -3, x_{2} = x_{3} + 3$  代入 ①, 得  $x_{1} = x_{3} + 4$ . 于是解得

$$
\left\{ \begin{array}{l} x _ {1} = x _ {3} + 4, \\ x _ {2} = x _ {3} + 3, \\ x _ {4} = - 3, \end{array} \right.
$$

其中  $x_{3}$  可任意取值.或令  $x_{3} = c$  ，方程组的解可记作

$$
\boldsymbol {x} = \left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \\ x _ {4} \end{array} \right) = \left( \begin{array}{c} c + 4 \\ c + 3 \\ c \\ - 3 \end{array} \right),
$$

即

$$
\boldsymbol {x} = c \left( \begin{array}{l} 1 \\ 1 \\ 1 \\ 0 \end{array} \right) + \left( \begin{array}{r} 4 \\ 3 \\ 0 \\ - 3 \end{array} \right), \tag {2}
$$

其中  $c$  为任意常数

在上述消元过程中，始终把方程组看作一个整体，即不是着眼于某一个方程的变形，而是着眼于整个方程组变成另一个方程组.其中用到三种变换，即：（i）交换方程次序  $(\text{口}$  与  $j$  相互替换）；（ii）以不等于0的数乘某个方程（以  $①\times k$  替换  $\text{口}$  ）；（iii）一个方程加上另一个方程的  $k$  倍(以  $① + k⑦$  替换  $\text{口}$  ).由于这三种变换都是可逆的，即

若  $(A)\xrightarrow{\text{①}\leftrightarrow\text{②}}(B)$  ，则  $(B)\xrightarrow{\text{①}\leftrightarrow\text{②}}(A)$

若  $(A)\xrightarrow{\text{口}k}(B)$  则  $(B)\xrightarrow{\text{口}\div k}(A)$

若  $(A)\xrightarrow{\textit{i}+k\textit{j}}(B)$  ，则  $(B)\xrightarrow{\textit{i}-k\textit{j}}(A)$

因此变换前的方程组与变换后的方程组是同解的，这三种变换都是方程组的同解变换，所以最后求得的解（2）是方程组（1）的全部解

在上述变换过程中，实际上只对方程组的系数和常数进行运算，未知数并未参与运算.因此，如果记方程组(1)的增广矩阵为

$$
\boldsymbol {B} = (\boldsymbol {A}, \boldsymbol {b}) = \left( \begin{array}{c c c c c} 2 & - 1 & - 1 & 1 & 2 \\ 1 & 1 & - 2 & 1 & 4 \\ 4 & - 6 & 2 & - 2 & 4 \\ 3 & 6 & - 9 & 7 & 9 \end{array} \right),
$$

那么上述对方程组的变换完全可以转换为对矩阵  $\pmb{B}$  的变换. 把方程组的上述三种同解变换移植到矩阵上, 就得到矩阵的三种初等变换

定义1 下面三种变换称为矩阵的初等行变换：

（i）对换两行（对换  $i,j$  两行，记作  $r_i\leftrightarrow r_j$  ）；

（ii）以数  $k \neq 0$  乘某一行中的所有元（第  $i$  行乘  $k$  ，记作  $r_i \times k$  ）；

（iii）把某一行所有元的  $k$  倍加到另一行对应的元上去（第  $j$  行的  $k$  倍加到第  $i$  行上，记作  $r_i + kr_j$ ）。

把定义中的“行”换成“列”，即得矩阵的初等列变换的定义（所用记号是把“r”换成“c”）.

矩阵的初等行变换与初等列变换，统称初等变换

显然，三种初等变换都是可逆的，且其逆变换是同一类型的初等变换；变换  $r_i \leftrightarrow r_j$  的逆变换就是其本身；变换  $r_i \times k$  的逆变换为  $r_i \times \left(\frac{1}{k}\right)$  （或记作  $r_i \div k$ ）；变换  $r_i + kr_j$  的逆变换为  $r_i + (-k)r_j$  （或记作  $r_i - kr_j$ ）。

如果矩阵  $A$  经有限次初等行变换变成矩阵  $B$ ，就称矩阵  $A$  与  $B$  行等价，记作  $A \sim B$ ；如果矩阵  $A$  经有限次初等列变换变成矩阵  $B$ ，就称矩阵  $A$  与  $B$  列等价，记作  $A \sim B$ ；如果矩阵  $A$  经有限次初等变换变成矩阵  $B$ ，就称矩阵  $A$  与  $B$  等价，记作  $A \sim B$ 。

矩阵之间的等价关系具有下列性质：

（i）反身性  $A\sim A$

（ii）对称性 若  $A\sim B$  ，则  $B\sim A$

（iii）传递性 若  $A\sim B,B\sim C$  ，则  $A\sim C$

下面用矩阵的初等行变换来解方程组（1），其过程可与方程组（1）的消元过程一一对照：

$$
\begin{array}{l} \boldsymbol {B} = \left( \begin{array}{r r r r r} 2 & - 1 & - 1 & 1 & 2 \\ 1 & 1 & - 2 & 1 & 4 \\ 4 & - 6 & 2 & - 2 & 4 \\ 3 & 6 & - 9 & 7 & 9 \end{array} \right) \\ \underbrace {r _ {1} \cdots r _ {2}} _ {r _ {3} \div 2} \left( \begin{array}{c c c c c} 1 & 1 & - 2 & 1 & 4 \\ 2 & - 1 & - 1 & 1 & 2 \\ 2 & - 3 & 1 & - 1 & 2 \\ 3 & 6 & - 9 & 7 & 9 \end{array} \right) = B _ {1} \\ \overbrace {r _ {4} - 3 r _ {1}} ^ {r _ {2} - r _ {3}} \left( \begin{array}{c c c c c} 1 & 1 & - 2 & 1 & 4 \\ 0 & 2 & - 2 & 2 & 0 \\ 0 & - 5 & 5 & - 3 & - 6 \\ 0 & 3 & - 3 & 4 & - 3 \end{array} \right) = B _ {2} \\ \underbrace {\frac {r _ {2} \div 2}{r _ {3} + 5 r _ {2}}} _ {r _ {4} - 3 r _ {2}} \left( \begin{array}{c c c c c} 1 & 1 & - 2 & 1 & 4 \\ 0 & 1 & - 1 & 1 & 0 \\ 0 & 0 & 0 & 2 & - 6 \\ 0 & 0 & 0 & 1 & - 3 \end{array} \right) = B _ {3} \\ \underbrace {r _ {3} + r _ {4}} _ {r _ {4} - 2 r _ {3}} \left( \begin{array}{c c c c c} 1 & 1 & - 2 & 1 & 4 \\ \hline 0 & 1 & - 1 & 1 & 0 \\ 0 & 0 & 0 & 1 & - 3 \\ 0 & 0 & 0 & 0 & 0 \end{array} \right) = B _ {4}. \\ \end{array}
$$

由方程组  $(B_{4})$  得到解（2）的回代过程，也可用矩阵的初等行变换来完成，即

$$
\boldsymbol {B} _ {4} \xrightarrow [ r _ {2} - r _ {3} ]{r _ {1} - r _ {2}} \left( \begin{array}{c c c c c} 1 & 0 & - 1 & 0 & 4 \\ \overline {{0}} & 1 & - 1 & 0 & 3 \\ 0 & 0 & 0 & 1 & - 3 \\ 0 & 0 & 0 & 0 & 0 \end{array} \right) = \boldsymbol {B} _ {5},
$$

$B_{5}$  对应方程组

$$
\left\{ \begin{array}{l} x _ {1} - x _ {3} = 4, \\ x _ {2} - x _ {3} = 3, \\ x _ {4} = - 3, \end{array} \right.
$$

取  $x_{3}$  为自由未知数，并令  $x_{3} = c$  ，即得

$$
\boldsymbol {x} = \left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \\ x _ {4} \end{array} \right) = \left( \begin{array}{l} c + 4 \\ c + 3 \\ c \\ - 3 \end{array} \right) = c \left( \begin{array}{l} 1 \\ 1 \\ 1 \\ 0 \end{array} \right) + \left( \begin{array}{l} 4 \\ 3 \\ 0 \\ - 3 \end{array} \right), \tag {2}
$$

其中  $c$  为任意常数

矩阵  $B_{4}$  和  $B_{5}$  的特点是：都可画出一条从第一行某元左方的竖线开始到最后一列某元下方的横线结束的阶梯线，它的左下方的元全为0；每段竖线的高度为一行，竖线的右方的第一个元为非零元，称为该非零行的首非零元。具有这样特点的矩阵称为行阶梯形矩阵。为明确起见给出如下定义：

定义2（1）非零矩阵若满足（i）非零行在零行的上面；（ii）非零行的首非零元所在列在上一行（如果存在的话）的首非零元所在列的右面，则称此矩阵为行阶梯形矩阵；

（2）进一步，若  $A$  是行阶梯形矩阵，并且还满足：（i）非零行的首非零元为1；（ii）首非零元所在的列的其他元均为0，则称  $A$  为行最简形矩阵

于是  $B_{4}$  和  $B_{5}$  都是行阶梯形矩阵，且  $B_{5}$  还是行最简形矩阵

用归纳法不难证明（这里不证）：对于任何非零矩阵  $A_{m \times n}$ ，总可经有限次初等行变换把它变为行阶梯形矩阵和行最简形矩阵。

利用初等行变换，把一个矩阵化为行阶梯形矩阵和行最简形矩阵，是一种很重要的运算.由引例可知，要解线性方程组只需把增广矩阵化为行最简形矩阵

由行最简形矩阵  $B_{5}$  ，即可写出方程组的解（2）；反之，由方程组的解（2）也可写出矩阵  $B_{5}$  .由此可猜想到一个矩阵的行最简形矩阵是惟一确定的（行阶梯形矩阵中非零行的行数也是惟一确定的）.

对行最简形矩阵再施以初等列变换，可变成一种形状更简单的矩阵，称为标准形.例如

$$
\boldsymbol {B} _ {5} = \left( \begin{array}{c c c c c} 1 & 0 & - 1 & 0 & 4 \\ 0 & 1 & - 1 & 0 & 3 \\ 0 & 0 & 0 & 1 & - 3 \\ 0 & 0 & 0 & 0 & 0 \end{array} \right) \overbrace {c _ {5} - 4 c _ {1} - 3 c _ {2} + 3 c _ {3}} ^ {c _ {3} \leftrightarrow c _ {4}} \left( \begin{array}{c c c c c} 1 & 0 & 0 & 0 & 0 \\ 0 & 1 & 0 & 0 & 0 \\ 0 & 0 & 1 & 0 & 0 \\ 0 & 0 & 0 & 0 & 0 \end{array} \right) = F,
$$

矩阵  $\pmb{F}$  称为矩阵  $\pmb{B}$  的标准形，其特点是： $\pmb{F}$  的左上角是一个单位矩阵，其余元全为0.

对于  $m \times n$  矩阵  $A$ , 总可经过初等变换(行变换和列变换)把它化为标准形

$$
F = \left( \begin{array}{c c} E _ {r} & O \\ O & O \end{array} \right) _ {m \times n},
$$

此标准形由  $m, n, r$  三个数完全确定，其中  $r$  就是行阶梯形矩阵中非零行的行数.

所有与  $A$  等价的矩阵组成一个集合，标准形  $\pmb{F}$  是这个集合中形状最简单的矩阵.

矩阵的初等变换是矩阵的一种最基本的运算，为探讨它的应用，需要研究它的性质，下面介绍它的一个最基本的性质.

定理1设  $A$  与  $\pmb{B}$  为  $m\times n$  矩阵，那么

（i）  $A\sim B$  的充分必要条件是存在  $m$  阶可逆矩阵  $P$  ，使  $PA = B$

(ii)  $A \sim B$  的充分必要条件是存在  $n$  阶可逆矩阵  $Q$ , 使  $AQ = B$ ;

（iii）  $A\sim B$  的充分必要条件是存在  $m$  阶可逆矩阵  $P$  及  $n$  阶可逆矩阵  $Q$  ，使 $PAQ = B.$

为证明定理1，我们引进初等矩阵的知识.

定义3 由单位矩阵  $E$  经过一次初等变换得到的矩阵称为初等矩阵

三种初等变换对应有三种初等矩阵

（i）把单位矩阵中第  $i,j$  两行对换（或第  $i,j$  两列对换），得初等矩阵

$$
\boldsymbol {E} (i, j) = \left( \begin{array}{c c c c c c c} 1 & & & & & \\ & \ddots & & & & \\ & & 1 & & & \\ & & 0 & \dots & 1 & & \\ & & & 1 & & \\ & & \vdots & \ddots & \vdots & & \\ & & & & 1 & & \\ & & 1 & \dots & 0 & & \\ & & & & & 1 & \\ & & & & & \ddots & \\ & & & & & & 1 \end{array} \right),
$$

用  $m$  阶初等矩阵  $E_{m}(i,j)$  左乘矩阵  $A = (a_{ij})_{m\times n}$ ，得

$$
\boldsymbol {E} _ {m} (i, j) \boldsymbol {A} = \left( \begin{array}{c c c} a _ {1 1} & a _ {1 2} & \dots a _ {1 n} \\ \vdots & \vdots & \vdots \\ a _ {j 1} & a _ {j 2} & \dots a _ {j n} \\ \vdots & \vdots & \vdots \\ a _ {i 1} & a _ {i 2} & \dots a _ {i n} \\ \vdots & \vdots & \vdots \\ a _ {m 1} & a _ {m 2} & \dots a _ {m n} \end{array} \right) \xleftarrow {\text {第} i \text {行}}
$$

其结果相当于对矩阵  $\mathbf{A}$  施行第一种初等行变换：把  $\mathbf{A}$  的第  $i$  行与第  $j$  行对换（ $r_i$

$\leftrightarrow r_{j})$  .类似地，以  $n$  阶初等矩阵  $\pmb {E}_n(i,j)$  右乘矩阵  $\mathbf{A}$  ，其结果相当于对矩阵  $\mathbf{A}$  施行第一种初等列变换：把  $\mathbf{A}$  的第  $i$  列与第  $j$  列对换  $(c_i\leftrightarrow c_j)$

（ii）以数  $k \neq 0$  乘单位矩阵的第  $i$  行（或第  $i$  列），得初等矩阵

$$
\pmb {E} (i (k)) = \left( \begin{array}{c c c c c c} 1 & & & & \\ & \ddots & & & \\ & & 1 & & \\ & & k & & \\ & & & 1 & & \\ & & & & \ddots & \\ & & & & & 1 \end{array} \right) \leftarrow \text {第} i \text {行},
$$

可以验知：以  $E_{m}(i(k))$  左乘矩阵  $\mathbf{A}$  ，其结果相当于以数  $k$  乘  $\mathbf{A}$  的第  $i$  行  $(r_i\times k)$  以  $E_{n}(i(k))$  右乘矩阵  $\mathbf{A}$  ，其结果相当于以数  $k$  乘  $\mathbf{A}$  的第  $i$  列  $(c_{i}\times k)$

（iii）以  $k$  乘单位矩阵的第  $j$  行加到第  $i$  行上或以  $k$  乘单位矩阵的第  $i$  列加到第  $j$  列上，得初等矩阵

$$
\boldsymbol {E} (\boldsymbol {i j} (k)) = \left[ \begin{array}{c c c c c} 1 & & & & \\ & \ddots & & \\ & 1 & \dots k & & \\ & & \ddots & \vdots & \\ & & & 1 & \\ & & & & \\ & & & & \ddots \\ & & & & 1 \end{array} \right] _ {\cdot}.
$$

可以验知：以  $E_{m}(ij(k))$  左乘矩阵  $\mathbf{A}$ ，其结果相当于把  $\mathbf{A}$  的第  $j$  行乘  $k$  加到第  $i$  行上  $(r_i + kr_j)$ ；以  $E_{n}(ij(k))$  右乘矩阵  $\mathbf{A}$ ，其结果相当于把  $\mathbf{A}$  的第  $i$  列乘  $k$  加到第  $j$  列上  $(c_j + kc_i)$ 。

归纳上面的讨论，可得

性质1 设  $A$  是一个  $m \times n$  矩阵，对  $A$  施行一次初等行变换，相当于在  $A$  的左边乘相应的  $m$  阶初等矩阵；对  $A$  施行一次初等列变换，相当于在  $A$  的右边乘相应的  $n$  阶初等矩阵。

显然初等矩阵都是可逆的，且其逆矩阵是同一类型的初等矩阵：  $E(i,j)^{-1} = E(i,j),E(i(k))^{-1} = E\left(i\left(\frac{1}{k}\right)\right),E(ij(k))^{-1} = E(ij(-k))$

性质2方阵  $A$  可逆的充分必要条件是存在有限个初等矩阵  $P_{1},P_{2},\dots ,P_{l}$  ，使  $A = P_{1}P_{2}\dots$ $P_{i}$

证先证充分性.设  $A = P_{1}P_{2}\dots P_{l}$  ，因初等矩阵可逆，有限个可逆矩阵的乘积仍可逆.故  $\mathbf{A}$

可逆.

再证必要性.设  $n$  阶方阵  $\mathbf{A}$  可逆，它经有限次初等行变换成为行最简形矩阵  $\pmb{B}$ . 由性质1，知有初等矩阵  $Q_{1},\dots ,Q_{l}$  使

$$
Q _ {1} \dots Q _ {1} A = B.
$$

因  $A, Q_{1}, \dots, Q_{l}$  均可逆，故  $B$  也可逆，从而  $B$  的非零行数为  $n$  ，即  $B$  有  $n$  个首非零元1，但  $B$  总共只有  $n$  个列，故  $B = E.$  于是

$$
A = Q _ {1} ^ {- 1} \dots Q _ {l} ^ {- 1} B = Q _ {1} ^ {- 1} \dots Q _ {l} ^ {- 1} E = Q _ {1} ^ {- 1} \dots Q _ {l} ^ {- 1} = P _ {1} \dots P _ {l},
$$

这里  $P_{i} = Q_{i}^{-1}$  为初等矩阵，即  $\mathbf{A}$  是若干个初等矩阵的乘积

证毕

下面应用初等矩阵的知识来证明定理1.

定理1的证明：

（i）依据  $A\sim B$  的定义和初等矩阵的性质，有

$A \sim B \Leftrightarrow A$  经有限次初等行变换变成  $B$

$\Leftrightarrow$  存在有限个  $m$  阶初等矩阵  $P_{1}, P_{2}, \dots, P_{l}$ , 使  $P_{l} \dots P_{2} P_{1} A = B$

$\Leftrightarrow$  存在  $m$  阶可逆矩阵  $\pmb{P}$  ，使  $PA = B$

类似可证明（ii）和（iii）

证毕

定理1把矩阵的初等变换与矩阵的乘法联系了起来，从而可以依据矩阵乘法的运算规律得到初等变换的运算规律，也可以利用矩阵的初等变换去研究矩阵的乘法。下面先给出定理1的一个推论，然后介绍一种利用初等变换求逆阵的方法。

推论 方阵  $A$  可逆的充分必要条件是  $A \sim E$ .

证  $A$  可逆  $\Leftrightarrow$  存在可逆矩阵  $P$  ，使  $PA = E$

$$
\Leftrightarrow A \sim E.
$$

证毕

定理1表明，如果  $A \sim B$  ，即  $A$  经一系列初等行变换变为  $B$  ，则有可逆矩阵  $P$  ，使  $PA = B$  那么，如何去求出这个可逆矩阵  $P$  ?

由于  $PA = B \Leftrightarrow \left\{ \begin{array}{l} PA = B, \\ PE = P \end{array} \right.$ $\Rightarrow P(A,E) = (B,P) \Leftrightarrow (A,E) \sim (B,P)$ ，因此，如果对矩阵  $(A,E)$  作初等行变换，那么，当把  $A$  变为  $B$  时， $E$  就变为  $P$ 。于是就得到所求的可逆矩阵  $P$ 。

例1设  $A = \begin{pmatrix} 2 & -1 & -1\\ 1 & 1 & -2\\ 4 & -6 & 2 \end{pmatrix}$  的行最简形矩阵为  $F$  ，求  $F$  ，并求一个可逆矩阵 $P$  ，使  $PA = F$

解 把  $A$  用初等行变换化成行最简形矩阵，即为  $F$ 。但需求出  $P$ ，故按上段所述，对  $(A, E)$  作初等行变换把  $A$  化成行最简形矩阵，便同时得到  $F$  和  $P$ 。运算如下：

$$
\begin{array}{l} (A, E) = \left( \begin{array}{c c c c c c} 2 & - 1 & - 1 & 1 & 0 & 0 \\ 1 & 1 & - 2 & 0 & 1 & 0 \\ 4 & - 6 & 2 & 0 & 0 & 1 \end{array} \right) \frac {r _ {1} \leftrightarrow r _ {2}}{r _ {3} - 2 r _ {2}} \left( \begin{array}{c c c c c c} 1 & 1 & - 2 & 0 & 1 & 0 \\ 0 & - 3 & 3 & 1 & - 2 & 0 \\ 0 & - 4 & 4 & - 2 & 0 & 1 \end{array} \right) \\ \overbrace {r _ {3} + 4 r _ {2}} ^ {r _ {2} - r _ {3}} \left( \begin{array}{c c c c c c} 1 & 0 & - 1 & - 3 & 3 & 1 \\ 0 & 1 & - 1 & 3 & - 2 & - 1 \\ 0 & 0 & 0 & 1 0 & - 8 & - 3 \end{array} \right), \\ \end{array}
$$

故  $F = \left( \begin{array}{rrr}1 & 0 & -1\\ 0 & 1 & -1\\ 0 & 0 & 0 \end{array} \right)$  为  $A$  的行最简形矩阵，而使  $PA = F$  的可逆矩阵

$$
\boldsymbol {P} = \left( \begin{array}{c c c} - 3 & 3 & 1 \\ 3 & - 2 & - 1 \\ 1 0 & - 8 & - 3 \end{array} \right).
$$

注上述解中所得  $(F,P)$  ，可继续作初等行变换  $r_3\times k,r_1 + kr_3,r_2 + kr_3$  ，则  $F$  不变而  $P$  变．由此可知本例中使  $PA = F$  的可逆矩阵  $P$  不是惟一的.

例2设  $A = \left( \begin{array}{rrr}0 & -2 & 1\\ 3 & 0 & -2\\ -2 & 3 & 0 \end{array} \right)$  ，证明  $A$  可逆，并求  $A^{-1}$

解如同例1，初等行变换把  $(A,E)$  化成  $(F,P)$  ，其中  $F$  为  $A$  的行最简形矩阵.如果  $F = E$  ，由定理1之推论知  $A$  可逆，并由  $PA = E$  ，知  $P = A^{-1}$  运算如下：

$$
\begin{array}{l} (A, E) = \left( \begin{array}{r r r r r r} 0 & - 2 & 1 & 1 & 0 & 0 \\ 3 & 0 & - 2 & 0 & 1 & 0 \\ - 2 & 3 & 0 & 0 & 0 & 1 \end{array} \right) \\ \frac {r _ {3} \times 3}{r _ {1} + r _ {2}} \left( \begin{array}{c c c c c c} 3 & 0 & - 2 & 0 & 1 & 0 \\ 0 & - 2 & 1 & 1 & 0 & 0 \\ 0 & 9 & - 4 & 0 & 2 & 3 \end{array} \right) \frac {r _ {3} \times 2}{r _ {3} + 9 r _ {2}} \left( \begin{array}{c c c c c c} 3 & 0 & - 2 & 0 & 1 & 0 \\ 0 & - 2 & 1 & 1 & 0 & 0 \\ 0 & 0 & 1 & 9 & 4 & 6 \end{array} \right) \\ \frac {r _ {1} + 2 r _ {3}}{r _ {2} - r _ {3}} \left( \begin{array}{c c c c c c} 3 & 0 & 0 & 1 8 & 9 & 1 2 \\ 0 & - 2 & 0 & - 8 & - 4 & - 6 \\ 0 & 0 & 1 & 9 & 4 & 6 \end{array} \right) \frac {r _ {1} \div 3}{r _ {2} \div (- 2)} \left( \begin{array}{c c c c c c} 1 & 0 & 0 & 6 & 3 & 4 \\ 0 & 1 & 0 & 4 & 2 & 3 \\ 0 & 0 & 1 & 9 & 4 & 6 \end{array} \right), \\ \end{array}
$$

因  $A\sim E$  ，故  $\pmb{A}$  可逆，且  $A^{-1} = \begin{pmatrix} 6 & 3 & 4\\ 4 & 2 & 3\\ 9 & 4 & 6 \end{pmatrix} .$

例3 求解矩阵方程  $AX = B$  ，其中  $A = \begin{pmatrix} 2 & 1 & -3 \\ 1 & 2 & -2 \\ -1 & 3 & 2 \end{pmatrix}, B = \begin{pmatrix} 1 & -1 \\ 2 & 0 \\ -2 & 5 \end{pmatrix}$ .

解设可逆矩阵  $P$  使  $PA = F$  为行最简形矩阵，则

$$
P (A, B) = (F, P B),
$$

因此对矩阵  $(A,B)$  作初等行变换把  $A$  变为  $F$  ，同时把  $B$  变为  $PB$  若  $F = E$  ，则  $A$  可逆，且  $P = A^{-1}$  ，这时所给方程有惟一解  $X = PB = A^{-1}B$  由

$$
(A, B) = \left( \begin{array}{c c c c c} 2 & 1 & - 3 & 1 & - 1 \\ 1 & 2 & - 2 & 2 & 0 \\ - 1 & 3 & 2 & - 2 & 5 \end{array} \right) \xrightarrow [ r _ {3} + r _ {1} ]{r _ {1} \leftrightarrow r _ {2}} \left( \begin{array}{c c c c c} 1 & 2 & - 2 & 2 & 0 \\ 0 & - 3 & 1 & - 3 & - 1 \\ 0 & 5 & 0 & 0 & 5 \end{array} \right)
$$

$$
\underbrace {r _ {3} \leftrightarrow r _ {2}} _ {r _ {3} + 3 r _ {2}} \left( \begin{array}{c c c c c} 1 & 2 & - 2 & 2 & 0 \\ 0 & 1 & 0 & 0 & 1 \\ 0 & 0 & 1 & - 3 & 2 \end{array} \right) \underbrace {r _ {1} - 2 r _ {2} + 2 r _ {3}} _ {r _ {1} - 2 r _ {2} + 2 r _ {3}} \left( \begin{array}{c c c c c} 1 & 0 & 0 & - 4 & 2 \\ 0 & 1 & 0 & 0 & 1 \\ 0 & 0 & 1 & - 3 & 2 \end{array} \right),
$$

可见  $A\sim E$  ，因此  $A$  可逆，且

$$
\boldsymbol {X} = \boldsymbol {A} ^ {- 1} \boldsymbol {B} = \left( \begin{array}{c c} - 4 & 2 \\ 0 & 1 \\ - 3 & 2 \end{array} \right)
$$

即为所给方程的惟一解.

例2和例3是一种用初等行变换求  $A^{-1}$  或  $A^{-1}B$  的方法，当  $A$  为3阶或更高阶的矩阵时，求  $A^{-1}$  或  $A^{-1}B$  通常都用此方法．这是当  $A$  为可逆矩阵时，求解方程  $AX = B$  的方法（求  $A^{-1}$  也就是求方程  $AX = E$  的解）．这方法就是把方程  $AX = B$  的增广矩阵  $(A,B)$  化为行最简形矩阵，从而求得方程的解．特别地，求解线性方程组  $Ax = b$  （ $A$  为可逆矩阵）时把增广矩阵  $(A,b)$  化为行最简形矩阵，其最后一列就是解向量，从而得到了一个求解线性方程组的新途径.

例4 求解线性方程组

$$
\left\{ \begin{array}{l} x _ {1} - x _ {2} - x _ {3} = 2, \\ 2 x _ {1} - x _ {2} - 3 x _ {3} = 1, \\ 3 x _ {1} + 2 x _ {2} - 5 x _ {3} = 0. \end{array} \right.
$$

解 记此方程组为  $Ax = b$  ，则增广矩阵

$$
\begin{array}{l} (A, b) = \left( \begin{array}{c c c c} 1 & - 1 & - 1 & 2 \\ 2 & - 1 & - 3 & 1 \\ 3 & 2 & - 5 & 0 \end{array} \right) \frac {r _ {2} - 2 r _ {1}}{r _ {3} - 3 r _ {1}} \left( \begin{array}{c c c c} 1 & - 1 & - 1 & 2 \\ 0 & 1 & - 1 & - 3 \\ 0 & 5 & - 2 & - 6 \end{array} \right) \\ \frac {r _ {1} + r _ {2}}{r _ {3} - 5 r _ {2}} \left( \begin{array}{c c c c} 1 & 0 & - 2 & - 1 \\ 0 & 1 & - 1 & - 3 \\ 0 & 0 & 1 & 3 \end{array} \right) \frac {r _ {1} + 2 r _ {3}}{r _ {2} + r _ {3}} \left( \begin{array}{c c c c} 1 & 0 & 0 & 5 \\ 0 & 1 & 0 & 0 \\ 0 & 0 & 1 & 3 \end{array} \right). \\ \end{array}
$$

因  $A\sim E$  ，故  $A$  可逆，于是方程组有解，且解为

$$
\boldsymbol {x} = \boldsymbol {A} ^ {- 1} \boldsymbol {b} = \left( \begin{array}{l} 5 \\ 0 \\ 3 \end{array} \right).
$$

此方程组我们已在第2章例16中分别用克拉默法则和逆矩阵求解过.比较这三种方法，显然这里介绍的方法最为方便和快捷

# §2 矩阵的秩

为了更好地理解矩阵的秩的概念，重新讨论上节引例中增广矩阵  $\pmb{B}$  及其行阶梯形矩阵  $B_{4}$  和  $B_{5}$

$$
\begin{array}{l} \boldsymbol {B} = \left( \begin{array}{c c c c c} 2 & - 1 & - 1 & 1 & 2 \\ 1 & 1 & - 2 & 1 & 4 \\ 4 & - 6 & 2 & - 2 & 4 \\ 3 & 6 & - 9 & 7 & 9 \end{array} \right) \sim \left( \begin{array}{c c c c c} 1 & 1 & - 2 & 1 & 4 \\ 0 & 1 & - 1 & 1 & 0 \\ 0 & 0 & 0 & 1 & - 3 \\ 0 & 0 & 0 & 0 & 0 \end{array} \right) = \boldsymbol {B} _ {4} \\ \sim \left( \begin{array}{c c c c c} 1 & 0 & - 1 & 0 & 4 \\ 0 & 1 & - 1 & 0 & 3 \\ 0 & 0 & 0 & 1 & - 3 \\ 0 & 0 & 0 & 0 & 0 \end{array} \right) = B _ {5}, \\ \end{array}
$$

我们发现  $B_{4}$  和  $B_{5}$  都恰好有3个非零行.自然要问：每一个与  $\pmb{B}$  行等价的行阶梯形矩阵是否都恰好有3个非零行？回答是肯定的.为阐明这一问题先引入矩阵子式的概念.

定义4 在  $m \times n$  矩阵  $\mathbf{A}$  中，任取  $k$  行与  $k$  列（ $k \leqslant m, k \leqslant n$ ），位于这些行列交叉处的  $k^2$  个元素，不改变它们在  $\mathbf{A}$  中所处的位置次序而得的  $k$  阶行列式，称为矩阵  $\mathbf{A}$  的  $k$  阶子式。

$m \times n$  矩阵  $A$  的  $k$  阶子式共有  $\mathrm{C}_m^k \cdot \mathrm{C}_n^k$  个.

现在来观察行阶梯形矩阵  $B_{4}$  的子式. 取  $B_{4}$  的第 1、第 2、第 3 行和第 1、第 2、第 4 列, 得到三阶非零子式  $\left| \begin{array}{lll} 1 & 1 & 1 \\ 0 & 1 & 1 \\ 0 & 0 & 1 \end{array} \right|$ ; 而它的任一四阶子式都将因含有零行而成为 0. 换言之,  $B_{4}$  中非零子式的最高阶数是 3. 同样  $B_{5}$  中非零子式的最高阶数也是 3.

非零子式在矩阵的初等行变换中的意义可以表述成如下的引理

引理 设  $A \sim B$ ，则  $A$  与  $B$  中非零子式的最高阶数相等。

证 先证  $B$  是  $A$  经过一次初等行变换而得的情形

设  $D$  是  $A$  中的  $r$  阶非零子式. 当  $A \xrightarrow{r_1^{r_2} r_3} B$  或  $A \xrightarrow{r_1 \times k} B$  时, 在  $B$  中总能找到与  $D$  相对应的  $r$  阶子式  $D_1$ , 由于  $D_1 = D$  或  $D_1 = -D$  或  $D_1 = kD$ , 因此  $D_1 \neq 0$ .

当  $A \xrightarrow{r_i + kr_j} B$  时，因为对于作变换  $r_i \leftrightarrow r_j$  时结论成立，所以只需考虑  $A \xrightarrow{r_1 + kr_2} B$  这一特殊情形. 分两种情形讨论：①  $D$  不包含  $A$  的第1行，这时  $D$  也是  $B$  的  $r$  阶非零子式；②  $D$  包含  $A$  的第1行，这时把  $B$  中与  $D$  对应的  $r$  阶子式  $D_1$  记作

$$
D _ {1} = \left| \begin{array}{c} r _ {1} + k r _ {2} \\ r _ {p} \\ \vdots \\ r _ {q} \end{array} \right| = \left| \begin{array}{c} r _ {1} \\ r _ {p} \\ \vdots \\ r _ {q} \end{array} \right| + k \left| \begin{array}{c} r _ {2} \\ r _ {p} \\ \vdots \\ r _ {q} \end{array} \right| = D + k D _ {2},
$$

若  $p = 2$  ，则  $D_{1} = D \neq 0$  ；若  $p \neq 2$  ，则  $D_{2}$  也是  $\pmb{B}$  的  $r$  阶子式，由  $D_{1} - kD_{2} = D \neq 0$  ，知  $D_{1}$  与  $D_{2}$  不同时为0.总之，  $\pmb{B}$  中存在  $r$  阶非零子式  $D_{1}$  或  $D_{2}$

记  $A$  和  $B$  中非零子式的最高阶数分别为  $s$  和  $t$ , 那么上述表明  $s \leqslant t$ . 因  $A$  经一次初等行变换成为  $B, B$  也就可经一次初等行变换成为  $A$ , 故又有  $t \leqslant s$ , 于是  $s = t$ .

经一次初等行变换结论成立，即可知经有限次初等行变换结论也成立. 证毕

现在可以回答本节一开始提出的问题了.

设  $C$  是任一与  $B$  行等价的行阶梯形矩阵，由引理， $C$  中非零子式的最高阶数应与  $B_4$  中非零子式的最高阶数相同，即  $C$  有且仅有3个非零行.

值得注意的是上面的讨论中，关心的并不是非零子式（作为行列式）本身，而是它的阶数，尤其是非零子式的最高阶数。由此给出矩阵的秩的定义：

定义5 设在矩阵  $A$  中有一个不等于0的  $r$  阶子式  $D$  ，且所有  $r + 1$  阶子式（如果存在的话）全等于0，那么  $D$  称为矩阵  $A$  的最高阶非零子式，数  $r$  称为矩阵 $A$  的秩，记作  $R(A)$  .并规定零矩阵的秩等于0.

由行列式的性质可知，在  $A$  中当所有  $r + 1$  阶子式全等于0时，所有高于  $r + 1$  阶的子式也全等于0，因此把  $r$  阶非零子式称为最高阶非零子式，而  $A$  的秩 $R(A)$  就是  $A$  的非零子式的最高阶数.

由于  $R(A)$  是  $A$  的非零子式的最高阶数，因此，若矩阵  $A$  中有某个  $s$  阶子式不为0，则  $R(A) \geqslant s$ ；若  $A$  中所有  $t$  阶子式全为0，则  $R(A) < t$ .

显然，若  $A$  为  $m \times n$  矩阵，则  $0 \leqslant R(A) \leqslant \min \{m, n\}$ .

由于行列式与其转置行列式相等，因此  $A^{\mathrm{T}}$  的子式与  $\mathbf{A}$  的子式对应相等，从而  $R(A^{\mathrm{T}}) = R(A)$

对于  $n$  阶矩阵  $\mathbf{A}$  ，由于  $\mathbf{A}$  的  $n$  阶子式只有一个  $|A|$  ，故当  $|A| \neq 0$  时  $R(A) = n$  ，当  $|A| = 0$  时  $R(A) < n$  可见可逆矩阵的秩等于矩阵的阶数，不可逆矩阵的秩

小于矩阵的阶数。因此，可逆矩阵又称满秩矩阵，不可逆矩阵（奇异矩阵）又称降秩矩阵。

矩阵的初等变换作为一种运算，其深刻意义在于它不改变矩阵的秩，即有

定理2 若  $A \sim B$ ，则  $R(A) = R(B)$ .

证 由引理, 只须证明  $A$  经初等列变换变成  $\pmb{B}$  的情形, 这时  $\mathbf{A}^{\mathrm{T}}$  经初等行变换变为  $\pmb{B}^{\mathrm{T}}$ , 由引理知  $R(\mathbf{A}^{\mathrm{T}}) = R(\mathbf{B}^{\mathrm{T}})$ , 又  $R(\mathbf{A}) = R(\mathbf{A}^{\mathrm{T}}), R(\mathbf{B}) = R(\mathbf{B}^{\mathrm{T}})$ , 因此  $R(\mathbf{A}) = R(\mathbf{B})$ .

总之，若  $A$  经有限次初等变换变为  $B$  （即  $A\sim B$  ），则  $R(A) = R(B)$  证毕由于  $A\sim B$  的充分必要条件是有可逆矩阵  $P,Q$  ，使  $PAQ = B$  ，因此可得

推论 若可逆矩阵  $P, Q$  使  $PAQ = B$ ，则  $R(A) = R(B)$ .

对于一般的矩阵，当行数与列数较高时，按定义求秩是很麻烦的。然而对于行阶梯形矩阵，如前所示，它的秩就等于非零行的行数，一看便知毋须计算。因此依据定理2把矩阵化为行阶梯形矩阵来求秩是方便而有效的方法。

例5 求矩阵  $A$  和  $B$  的秩，其中

$$
\boldsymbol {A} = \left( \begin{array}{l l l} 1 & 2 & 3 \\ 2 & 3 & - 5 \\ 4 & 7 & 1 \end{array} \right), \boldsymbol {B} = \left( \begin{array}{l l l l l l} 3 & 2 & 0 & 5 & 0 \\ 3 & - 2 & 3 & 6 & - 1 \\ 2 & 0 & 1 & 5 & - 3 \\ 1 & 6 & - 4 & - 1 & 4 \end{array} \right).
$$

解 在  $A$  中, 容易看出一个 2 阶子式  $\left| \begin{array}{ll}1 & 2\\ 2 & 3 \end{array} \right| \neq 0, A$  的 3 阶子式只有一个  $|A|$ , 经计算可知  $|A| = 0$ , 因此  $R(A) = 2$ .

对  $\pmb{B}$  作初等行变换变成行阶梯形矩阵

$$
\begin{array}{l} \boldsymbol {B} = \left( \begin{array}{c c c c c} 3 & 2 & 0 & 5 & 0 \\ 3 & - 2 & 3 & 6 & - 1 \\ 2 & 0 & 1 & 5 & - 3 \\ 1 & 6 & - 4 & - 1 & 4 \end{array} \right) \overbrace {\underbrace {r _ {3} - 2 r _ {1}} _ {r _ {4} - 3 r _ {1}}} ^ {r _ {1} + r _ {4}} \left( \begin{array}{c c c c c} 1 & 6 & - 4 & - 1 & 4 \\ 0 & - 4 & 3 & 1 & - 1 \\ 0 & - 1 2 & 9 & 7 & - 1 1 \\ 0 & - 1 6 & 1 2 & 8 & - 1 2 \end{array} \right) \\ \underbrace {r _ {3} - 3 r _ {2}} _ {r _ {4} - 4 r _ {2}} \left( \begin{array}{c c c c c c} 1 & 6 & - 4 & - 1 & 4 \\ 0 & - 4 & 3 & 1 & - 1 \\ 0 & 0 & 0 & 4 & - 8 \\ 0 & 0 & 0 & 4 & - 8 \end{array} \right) \underbrace {r _ {4} - r _ {3}} _ {r _ {4} - r _ {3}} \left( \begin{array}{c c c c c c} 1 & 6 & - 4 & - 1 & 4 \\ 0 & - 4 & 3 & 1 & - 1 \\ 0 & 0 & 0 & 4 & - 8 \\ 0 & 0 & 0 & 0 & 0 \end{array} \right), \\ \end{array}
$$

因为行阶梯形矩阵有3个非零行，所以  $R(B) = 3$

例6 设  $A = \left( \begin{array}{rrrr}1 & -2 & 2 & -1\\ 2 & -4 & 8 & 0\\ -2 & 4 & -2 & 3\\ 3 & -6 & 0 & -6 \end{array} \right),b = \left( \begin{array}{l}1\\ 2\\ 3\\ 4 \end{array} \right),$

求矩阵  $A$  及矩阵  $B = (A, b)$  的秩.

解 对  $B$  作初等行变换变为行阶梯形矩阵，设  $B$  的行阶梯形矩阵为  $\widetilde{B} = (\widetilde{A},\widetilde{b})$  ，则  $\widetilde{A}$  就是  $A$  的行阶梯形矩阵，故从  $\widetilde{B} = (\widetilde{A},\widetilde{b})$  中可同时看出  $R(A)$  及  $R(B)$

$$
\begin{array}{l} \boldsymbol {B} = \left( \begin{array}{r r r r r} 1 & - 2 & 2 & - 1 & 1 \\ 2 & - 4 & 8 & 0 & 2 \\ - 2 & 4 & - 2 & 3 & 3 \\ 3 & - 6 & 0 & - 6 & 4 \end{array} \right) \overbrace {r _ {4} - 3 r _ {1}} ^ {r _ {2} - 2 r _ {1}} \left( \begin{array}{r r r r r} 1 & - 2 & 2 & - 1 & 1 \\ 0 & 0 & 4 & 2 & 0 \\ 0 & 0 & 2 & 1 & 5 \\ 0 & 0 & - 6 & - 3 & 1 \end{array} \right) \\ \underbrace {\frac {r _ {2} \div 2}{r _ {3} - r _ {2}}} _ {r _ {4} + 3 r _ {2}} \left( \begin{array}{c c c c c} 1 & - 2 & 2 & - 1 & 1 \\ 0 & 0 & 2 & 1 & 0 \\ 0 & 0 & 0 & 0 & 5 \\ 0 & 0 & 0 & 0 & 1 \end{array} \right) \xlongequal {r _ {3} \div s} \underbrace {\left( \begin{array}{c c c c c} 1 & - 2 & 2 & - 1 & 1 \\ 0 & 0 & 2 & 1 & 0 \\ 0 & 0 & 0 & 0 & 1 \\ 0 & 0 & 0 & 0 & 0 \end{array} \right)} \\ \end{array}
$$

因此

$$
R (\boldsymbol {A}) = 2, R (\boldsymbol {B}) = 3.
$$

从矩阵  $\pmb{B}$  的行阶梯形矩阵可知，本例中的  $A$  与  $\textit{\textbf{b}}$  所对应的线性方程组 $Ax = b$  是无解的，这是因为行阶梯形矩阵的第3行表示矛盾方程  $0 = 1$

例7设  $A = \left( \begin{array}{rrrr}1 & 2 & -1 & 1\\ 3 & 2 & \lambda & -1\\ 5 & 6 & 3 & \mu \end{array} \right),$

已知  $R(A) = 2$  ，求  $\lambda$  与  $\mu$  的值

解  $A \frac{r_2 - 3r_1}{r_3 - 5r_1} \left( \begin{array}{cccc} 1 & 2 & -1 & 1 \\ 0 & -4 & \lambda + 3 & -4 \\ 0 & -4 & 8 & \mu - 5 \end{array} \right) \xrightarrow{r_3 - r_2} \left( \begin{array}{cccc} 1 & 2 & -1 & 1 \\ 0 & -4 & \lambda + 3 & -4 \\ 0 & 0 & 5 - \lambda & \mu - 1 \end{array} \right),$

因  $R(A) = 2$  ，故

$$
\left\{ \begin{array}{l l} {5 - \lambda = 0  ,} \\ {\mu - 1 = 0  ,} \end{array} \right. \quad \text {即} \quad \left\{ \begin{array}{l l} {\lambda = 5  ,} \\ {\mu = 1.} \end{array} \right.
$$

下面讨论矩阵的秩的性质. 前面我们已经提出了矩阵秩的一些最基本的性质, 归纳起来有

①  $0 \leqslant R\left(A_{m \times n}\right) \leqslant \min \{m, n\}$ .

②  $R(\mathbf{A}^{\mathrm{T}}) = R(\mathbf{A})$

③ 若  $A \sim B$ , 则  $R(A) = R(B)$ .

$④$  若  $P,Q$  可逆，则  $R(PAQ) = R(A)$

下面再介绍几个常用的矩阵秩的性质：

$⑤$ $\max \{R(A),R(B)\} \leqslant R(A,B)\leqslant R(A) + R(B),$

特别地，当  $B = b$  为非零列向量时，有

$$
R (\boldsymbol {A}) \leqslant R (\boldsymbol {A}, \boldsymbol {b}) \leqslant R (\boldsymbol {A}) + 1.
$$

证 因为  $A$  的最高阶非零子式总是  $(A, B)$  的非零子式，所以  $R(A) \leqslant R(A, B)$ . 同理有  $R(B) \leqslant R(A, B)$ . 两式合起来，即为

$$
\max  \left\{R (A), R (B) \right\} \leqslant R (A, B).
$$

设  $R(A) = r, R(B) = t$ . 把  $\mathbf{A}^{\mathrm{T}}$  和  $\mathbf{B}^{\mathrm{T}}$  分别作初等行变换化为行阶梯形矩阵  $\widetilde{\mathbf{A}}$  和  $\widetilde{\mathbf{B}}$ . 因由性质2， $R(\mathbf{A}^{\mathrm{T}}) = r, R(\mathbf{B}^{\mathrm{T}}) = t$ ，故  $\widetilde{\mathbf{A}}$  和  $\widetilde{\mathbf{B}}$  中分别含  $r$  个和  $t$  个非零行，从而  $\binom{\widetilde{\mathbf{A}}}{\widetilde{\mathbf{B}}}$  中只含  $r + t$  个非零行，并且  $\binom{\mathbf{A}^{\mathrm{T}}}{\mathbf{B}^{\mathrm{T}}} \sim \binom{\widetilde{\mathbf{A}}}{\widetilde{\mathbf{B}}}$ . 于是

$$
R (\boldsymbol {A}, \boldsymbol {B}) = R \binom {\boldsymbol {A} ^ {\mathrm {T}}} {\boldsymbol {B} ^ {\mathrm {T}}} ^ {\mathrm {T}} = R \binom {\boldsymbol {A} ^ {\mathrm {T}}} {\boldsymbol {B} ^ {\mathrm {T}}} = R \binom {\widetilde {\boldsymbol {A}}} {\widetilde {\boldsymbol {B}}} \leqslant r + t = R (\boldsymbol {A}) + R (\boldsymbol {B}). \quad \text {证 毕}
$$

例如令

$$
\boldsymbol {A} = \left( \begin{array}{l l} 1 & 0 \\ 0 & 1 \\ 0 & 0 \end{array} \right), \boldsymbol {B} = \left( \begin{array}{l} 0 \\ 0 \\ 1 \end{array} \right), \boldsymbol {C} = \left( \begin{array}{l} 1 \\ 1 \\ 0 \end{array} \right),
$$

则

$$
R (\boldsymbol {A}, \boldsymbol {B}) = R \left( \begin{array}{l l l} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 1 \end{array} \right) = 3 = R (\boldsymbol {A}) + R (\boldsymbol {B}),
$$

$$
R (A, C) = R \left( \begin{array}{l l l} 1 & 0 & 1 \\ 0 & 1 & 1 \\ 0 & 0 & 0 \end{array} \right) = 2 <   R (A) + R (C).
$$

⑥  $R(A + B) \leqslant R(A) + R(B)$ .

证 无妨设  $A, B$  为  $m \times n$  矩阵. 对矩阵  $\left( \begin{array}{c} A + B \\ B \end{array} \right)$  作初等行变换  $r_i - r_{n+i}$  ( $i = 1, 2, \dots, n$ ) 即得

$$
\left( \begin{array}{c} A + B \\ B \end{array} \right) \sim \left( \begin{array}{c} A \\ B \end{array} \right),
$$

于是

$$
\begin{array}{l} R (A + B) \leqslant R \binom {A + B} {B} = R \binom {A} {B} = R \left(A ^ {\mathrm {T}}, B ^ {\mathrm {T}}\right) ^ {\mathrm {T}} = R \left(A ^ {\mathrm {T}}, B ^ {\mathrm {T}}\right) \stackrel {\text {由 ⑤}} {\leqslant} R \left(A ^ {\mathrm {T}}\right) + R \left(B ^ {\mathrm {T}}\right) \\ = R (\boldsymbol {A}) + R (\boldsymbol {B}). \quad \text {证 毕} \\ \end{array}
$$

后面我们还要介绍两条常用的性质，现先罗列于下：

⑦  $R(AB) \leqslant \min \{R(A), R(B)\}$  （见下节定理7）

⑧ 若  $A_{m \times n} B_{n \times l} = O$ ，则  $R(A) + R(B) \leqslant n$ （见下章例13）.

例8设  $A$  为  $n$  阶矩阵，证明  $R(A + E) + R(A - E)\geqslant n.$

证 因  $(A + E) + (E - A) = 2E$  ，由性质  $⑥$  ，有

$$
R (A + E) + R (E - A) \geqslant R (2 E) = n,
$$

而  $R(E - A) = R(A - E)$  ，所以

$$
R (A + E) + R (A - E) \geqslant n.
$$

例9证明：若  $A_{m\times n}B_{n\times l} = C$  ，且  $R(A) = n$  ，则  $R(B) = R(C)$

证 因  $R(A) = n$  ，知  $\pmb{A}$  的行最简形矩阵为  $\left( \begin{array}{c}E_{n}\\ O \end{array} \right)_{m\times n}$  并有  $m$  阶可逆矩阵  $\pmb{P}$  使  $PA = \left( \begin{array}{l}E_{n}\\ O \end{array} \right)$  .于是

$$
P C = P A B = \left( \begin{array}{c} E _ {n} \\ O \end{array} \right) B = \left( \begin{array}{c} B \\ O \end{array} \right).
$$

由矩阵秩的性质④，知  $R(C) = R(PC)$ ，而  $R\left( \begin{array}{c}B\\ O \end{array} \right) = R(B)$ ，故

$$
R (\boldsymbol {C}) = R (\boldsymbol {B}).
$$

本例中的矩阵  $\mathbf{A}$  的秩等于它的列数，这样的矩阵称为列满秩矩阵。当  $\mathbf{A}$  为方阵时，列满秩矩阵就成为满秩矩阵，也就是可逆矩阵。因此，本例的结论当  $\mathbf{A}$  为方阵这一特殊情形时就是矩阵秩的性质④。

本例另一种重要的特殊情形是  $C = O$  ，这时结论为

设  $AB = O$  ，若  $A$  为列满秩矩阵，则  $B = O$

这是因为，按本例的结论，这时有  $R(\boldsymbol {B}) = 0$  ，故  $\pmb {B} = \pmb{O}$  .这一结论通常称为矩阵乘法的消去律.

# § 3 线性方程组的解

设有  $n$  个未知数  $m$  个方程的线性方程组

$$
\left\{ \begin{array}{l} a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n} = b _ {1}, \\ a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n} = b _ {2}, \\ \dots \dots \dots \dots \\ a _ {m 1} x _ {1} + a _ {m 2} x _ {2} + \dots + a _ {m n} x _ {n} = b _ {m}, \end{array} \right. \tag {3}
$$

（3）式可以写成以向量  $\pmb{x}$  为未知元的向量方程

$$
A x = b, \tag {4}
$$

第二章中已经说明，线性方程组（3）与向量方程（4）将混同使用而不加区分，解

与解向量的名称亦不加区别

线性方程组（3）如果有解，就称它是相容的；如果无解，就称它不相容。利用系数矩阵  $A$  和增广矩阵  $B = (A, b)$  的秩，可以方便地讨论线性方程组是否有解（即是否相容）以及有解时解是否惟一等问题，其结论是

定理3  $n$  元线性方程组  $Ax = b$

（i）无解的充分必要条件是  $R(A) < R(A, b)$ ；

（ii）有惟一解的充分必要条件是  $R(A) = R(A, b) = n$

（iii）有无限多解的充分必要条件是  $R(A) = R(A, b) < n.$

证只需证明条件的充分性，因为（i），（ii），（iii）中条件的必要性依次是(ii)(iii)，(i)(iii)，(i)(ii)中条件的充分性的逆否命题.

设  $R(A) = r$  为叙述方便，无妨设  $\pmb {B} = (A,b)$  的行最简形矩阵为

$$
\widetilde {\boldsymbol {B}} = \left( \begin{array}{c c c c c c c c} 1 & 0 & \dots & 0 & b _ {1 1} & \dots & b _ {1, n - r} & d _ {1} \\ 0 & 1 & \dots & 0 & b _ {2 1} & \dots & b _ {2, n - r} & d _ {2} \\ \vdots & \vdots & & \vdots & \vdots & & \vdots & \vdots \\ 0 & 0 & \dots & 1 & b _ {r 1} & \dots & b _ {r, n - r} & d _ {r} \\ 0 & 0 & \dots & 0 & 0 & \dots & 0 & d _ {r + 1} \\ 0 & 0 & \dots & 0 & 0 & \dots & 0 & 0 \\ \vdots & \vdots & & \vdots & \vdots & & \vdots & \vdots \\ 0 & 0 & \dots & 0 & 0 & \dots & 0 & 0 \end{array} \right).
$$

（i）若  $R(A) < R(B)$ ，则  $\widetilde{B}$  中的  $d_{r+1} = 1$ ，于是  $\widetilde{B}$  的第  $r+1$  行对应矛盾方程  $0 = 1$ ，故方程（4）无解.

（ii）若  $R(A) = R(B)$ ，则进一步把  $\pmb{B}$  化成行最简形矩阵，而对于齐次线性方程组，则把系数矩阵  $\pmb{A}$  化成行最简形矩阵.

（iii）设  $R(A) = R(B) = r$  ，把行最简形中  $r$  个非零行的首非零元所对应的未知数取作非自由未知数，其余  $n - r$  个未知数取作自由未知数，并令自由未知数分别等于  $c_{1}, c_{2}, \dots, c_{n - r}$ ，由  $B$  （或  $A$  ）是行最简形矩阵，即可写出含  $n - r$  个参数的通解.

例10 求解齐次线性方程组

$$
\left\{ \begin{array}{l} x _ {1} + 2 x _ {2} + 2 x _ {3} + x _ {4} = 0, \\ 2 x _ {1} + x _ {2} - 2 x _ {3} - 2 x _ {4} = 0, \\ x _ {1} - x _ {2} - 4 x _ {3} - 3 x _ {4} = 0. \end{array} \right.
$$

解对系数矩阵  $\pmb{A}$  施行初等行变换变为行最简形矩阵

$$
\begin{array}{l} \boldsymbol {A} = \left( \begin{array}{c c c c} 1 & 2 & 2 & 1 \\ 2 & 1 & - 2 & - 2 \\ 1 & - 1 & - 4 & - 3 \end{array} \right) \xrightarrow [ r _ {3} - r _ {1} ]{r _ {2} - 2 r _ {1}} \left( \begin{array}{c c c c} 1 & 2 & 2 & 1 \\ 0 & - 3 & - 6 & - 4 \\ 0 & - 3 & - 6 & - 4 \end{array} \right) \\ \overbrace {r _ {2} \div (- 3)} ^ {r _ {3} - r _ {2}} \left( \begin{array}{c c c c} 1 & 2 & 2 & 1 \\ 0 & 1 & 2 & \frac {4}{3} \\ 0 & 0 & 0 & 0 \end{array} \right) \overbrace {r _ {1} - 2 r _ {2}} ^ {r _ {1} - 2 r _ {2}} \left( \begin{array}{c c c c} 1 & 0 & - 2 & - \frac {5}{3} \\ 0 & 1 & 2 & \frac {4}{3} \\ 0 & 0 & 0 & 0 \end{array} \right), \\ \end{array}
$$

即得与原方程组同解的方程组

$$
\left\{ \begin{array}{l} x _ {1} - 2 x _ {3} - \frac {5}{3} x _ {4} = 0, \\ x _ {2} + 2 x _ {3} + \frac {4}{3} x _ {4} = 0, \end{array} \right.
$$

由此即得

$$
\left\{ \begin{array}{l l} x _ {1} = 2 x _ {3} + \frac {5}{3} x _ {4}, \\ x _ {2} = - 2 x _ {3} - \frac {4}{3} x _ {4} \end{array} \right. (x _ {3}, x _ {4} \text {可 任 意 取 值}).
$$

令  $x_{3} = c_{1}, x_{4} = c_{2}$ ，把它写成通常的参数形式

$$
\left\{ \begin{array}{l} x _ {1} = 2 c _ {1} + \frac {5}{3} c _ {2}, \\ x _ {2} = - 2 c _ {1} - \frac {4}{3} c _ {2}, \\ x _ {3} = c _ {1}, \\ x _ {4} = c _ {2}, \end{array} \right.
$$

其中  $c_{1}, c_{2}$  为任意实数，或写成向量形式

$$
\left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \\ x _ {4} \end{array} \right) = \left( \begin{array}{c} 2 c _ {1} + \frac {5}{3} c _ {2} \\ - 2 c _ {1} - \frac {4}{3} c _ {2} \\ c _ {1} \\ c _ {2} \end{array} \right) = c _ {1} \left( \begin{array}{c} 2 \\ - 2 \\ 1 \\ 0 \end{array} \right) + c _ {2} \left( \begin{array}{c} \frac {5}{3} \\ - \frac {4}{3} \\ 0 \\ 1 \end{array} \right).
$$

例11 求解非齐次线性方程组

$$
\left\{ \begin{array}{l} x _ {1} - 2 x _ {2} + 3 x _ {3} - x _ {4} = 1, \\ 3 x _ {1} - x _ {2} + 5 x _ {3} - 3 x _ {4} = 2, \\ 2 x _ {1} + x _ {2} + 2 x _ {3} - 2 x _ {4} = 3. \end{array} \right.
$$

解 对增广矩阵  $\pmb{B}$  施行初等行变换

$$
\begin{array}{l} \boldsymbol {B} = \left( \begin{array}{r r r r r} 1 & - 2 & 3 & - 1 & 1 \\ 3 & - 1 & 5 & - 3 & 2 \\ 2 & 1 & 2 & - 2 & 3 \end{array} \right) \\ \frac {r _ {2} - 3 r _ {1}}{r _ {3} - 2 r _ {1}} \left( \begin{array}{c c c c c} 1 & - 2 & 3 & - 1 & 1 \\ 0 & 5 & - 4 & 0 & - 1 \\ 0 & 5 & - 4 & 0 & 1 \end{array} \right) \xlongequal {r _ {3} - r _ {2}} \left( \begin{array}{c c c c c} 1 & - 2 & 3 & - 1 & 1 \\ 0 & 5 & - 4 & 0 & - 1 \\ 0 & 0 & 0 & 0 & 2 \end{array} \right), \\ \end{array}
$$

可见  $R(A) = 2, R(B) = 3$ ，故方程组无解

例12 求解非齐次线性方程组

$$
\left\{ \begin{array}{l} x _ {1} + x _ {2} - 3 x _ {3} - x _ {4} = 1, \\ 3 x _ {1} - x _ {2} - 3 x _ {3} + 4 x _ {4} = 4, \\ x _ {1} + 5 x _ {2} - 9 x _ {3} - 8 x _ {4} = 0. \end{array} \right.
$$

解 对增广矩阵  $\pmb{B}$  施行初等行变换

$$
\begin{array}{l} \boldsymbol {B} = \left( \begin{array}{c c c c c} 1 & 1 & - 3 & - 1 & 1 \\ 3 & - 1 & - 3 & 4 & 4 \\ 1 & 5 & - 9 & - 8 & 0 \end{array} \right) \xlongequal {r _ {2} - 3 r _ {1}} \left( \begin{array}{c c c c c} 1 & 1 & - 3 & - 1 & 1 \\ 0 & - 4 & 6 & 7 & 1 \\ 0 & 4 & - 6 & - 7 & - 1 \end{array} \right) \\ \overbrace {r _ {2} \div (- 4)} ^ {r _ {3} + r _ {2}} \left( \begin{array}{c c c c c} 1 & 1 & - 3 & - 1 & 1 \\ 0 & 1 & - \frac {3}{2} & - \frac {7}{4} & - \frac {1}{4} \\ 0 & 0 & 0 & 0 & 0 \end{array} \right) \widetilde {\left. r _ {1} - r _ {2} \right.} \left( \begin{array}{c c c c c} 1 & 0 & - \frac {3}{2} & \frac {3}{4} & \frac {5}{4} \\ 0 & 1 & - \frac {3}{2} & - \frac {7}{4} & - \frac {1}{4} \\ 0 & 0 & 0 & 0 & 0 \end{array} \right), \\ \end{array}
$$

即得

$$
\left\{ \begin{array}{l} x _ {1} = \frac {3}{2} x _ {3} - \frac {3}{4} x _ {4} + \frac {5}{4}, \\ x _ {2} = \frac {3}{2} x _ {3} + \frac {7}{4} x _ {4} - \frac {1}{4}, \\ x _ {3} = x _ {3}, \\ x _ {4} = x _ {4}, \end{array} \right.
$$

亦即

$$
\left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \\ x _ {4} \end{array} \right) = c _ {1} \left( \begin{array}{l} \frac {3}{2} \\ \frac {3}{2} \\ 1 \\ 0 \end{array} \right) + c _ {2} \left( \begin{array}{c} - \frac {3}{4} \\ \frac {7}{4} \\ 0 \\ 1 \end{array} \right) + \left( \begin{array}{l} \frac {5}{4} \\ - \frac {1}{4} \\ 0 \\ 0 \end{array} \right) (c _ {1}, c _ {2} \in \mathbb {R}).
$$

例13 设有线性方程组

$$
\left\{ \begin{array}{r l} (1 + \lambda) x _ {1} & + x _ {2} \\ x _ {1} + (1 + \lambda) x _ {2} & + x _ {3} = 3, \\ x _ {1} & + x _ {2} + (1 + \lambda) x _ {3} = \lambda , \end{array} \right.
$$

问  $\lambda$  取何值时，此方程组（1）有惟一解；（2）无解；（3）有无限多解？并在有无限多解时求其通解.

解法1 对增广矩阵  $B = (A, b)$  作初等行变换把它变为行阶梯形矩阵，有

$$
\begin{array}{l} \boldsymbol {B} = \left( \begin{array}{c c c c} 1 + \lambda & 1 & 1 & 0 \\ 1 & 1 + \lambda & 1 & 3 \\ 1 & 1 & 1 + \lambda & \lambda \end{array} \right) \xlongequal {r _ {1} \leftrightarrow r _ {3}} \left( \begin{array}{c c c c} 1 & 1 & 1 + \lambda & \lambda \\ 1 & 1 + \lambda & 1 & 3 \\ 1 + \lambda & 1 & 1 & 0 \end{array} \right) \\ \widetilde {r _ {2} - r _ {1}} _ {r _ {3} - (1 + \lambda) r _ {1}} \left( \begin{array}{c c c c} 1 & 1 & 1 + \lambda & \lambda \\ 0 & \lambda & - \lambda & 3 - \lambda \\ 0 & - \lambda & - \lambda (2 + \lambda) & - \lambda (1 + \lambda) \end{array} \right) \\ \widetilde {r _ {3} + r _ {2}} \left( \begin{array}{c c c c} 1 & 1 & 1 + \lambda & \lambda \\ 0 & \lambda & - \lambda & 3 - \lambda \\ 0 & 0 & - \lambda (3 + \lambda) & (1 - \lambda) (3 + \lambda) \end{array} \right). \\ \end{array}
$$

（1）当  $\lambda \neq 0$  且  $\lambda \neq -3$  时，  $R(A) = R(B) = 3$  ，方程组有惟一解；

（2）当  $\lambda = 0$  时，  $R(A) = 1,R(B) = 2$  ，方程组无解；

（3）当  $\lambda = -3$  时，  $R(A) = R(B) = 2$  ，方程组有无限多个解，这时

$$
\boldsymbol {B} \sim \left( \begin{array}{c c c c} 1 & 1 & - 2 & - 3 \\ 0 & - 3 & 3 & 6 \\ 0 & 0 & 0 & 0 \end{array} \right) \sim \left( \begin{array}{c c c c} 1 & 0 & - 1 & - 1 \\ 0 & 1 & - 1 & - 2 \\ 0 & 0 & 0 & 0 \end{array} \right),
$$

由此便得通解

$\left\{ \begin{array}{l}x_{1} = x_{3} - 1,\\ x_{2} = x_{3} - 2 \end{array} \right.$  （  $x_{3}$  可任意取值），

即

$$
\left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \end{array} \right) = c \left( \begin{array}{l} 1 \\ 1 \\ 1 \end{array} \right) + \left( \begin{array}{l} - 1 \\ - 2 \\ 0 \end{array} \right) (c \in \mathbb {R}).
$$

解法2 因系数矩阵  $A$  为3阶方阵，故有  $R(A) \leqslant R(A, b)_{3 \times 4} \leqslant 3.$  于是由定理3，知方程有惟一解的充分必要条件是  $A$  的秩  $R(A) = 3$  ，即  $|A| \neq 0$  而

$$
| A | = \left| \begin{array}{c c c} 1 + \lambda & 1 & 1 \\ 1 & 1 + \lambda & 1 \\ 1 & 1 & 1 + \lambda \end{array} \right| = (3 + \lambda) \left| \begin{array}{c c c} 1 & 1 & 1 \\ 1 & 1 + \lambda & 1 \\ 1 & 1 & 1 + \lambda \end{array} \right|
$$

$$
= (3 + \lambda) \left| \begin{array}{c c c} 1 & 1 & 1 \\ 0 & \lambda & 0 \\ 0 & 0 & \lambda \end{array} \right| = (3 + \lambda) \lambda^ {2},
$$

因此，当  $\lambda \neq 0$  且  $\lambda \neq -3$  时，方程组有惟一解

当  $\lambda = 0$  时

$$
\boldsymbol {B} = \left( \begin{array}{c c c c} 1 & 1 & 1 & 0 \\ 1 & 1 & 1 & 3 \\ 1 & 1 & 1 & 0 \end{array} \right) \sim \left( \begin{array}{c c c c} 1 & 1 & 1 & 0 \\ 0 & 0 & 0 & 1 \\ 0 & 0 & 0 & 0 \end{array} \right),
$$

知  $R(A) = 1, R(B) = 2$ ，故方程组无解.

当  $\lambda = -3$  时

$$
\boldsymbol {B} = \left( \begin{array}{c c c c} - 2 & 1 & 1 & 0 \\ 1 & - 2 & 1 & 3 \\ 1 & 1 & - 2 & - 3 \end{array} \right) \sim \left( \begin{array}{c c c c} 1 & 0 & - 1 & - 1 \\ 0 & 1 & - 1 & - 2 \\ 0 & 0 & 0 & 0 \end{array} \right),
$$

知  $R(A) = R(B) = 2$  ，故方程组有无限多个解，且通解为

$$
\left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \end{array} \right) = c \left( \begin{array}{l} 1 \\ 1 \\ 1 \end{array} \right) + \left( \begin{array}{l} - 1 \\ - 2 \\ 0 \end{array} \right) (c \in \mathbb {R}).
$$

比较解法1与解法2，显见解法2较简单.但解法2的方法只适用于系数矩阵为方阵的情形.

对含参数的矩阵作初等变换时，例如在本例中对矩阵  $\pmb{B}$  作初等变换时，由于  $\lambda +1,\lambda +3$  等因式可以等于0，故不宜作诸如  $r_2 - \frac{1}{\lambda + 1} r_1,r_2\times (\lambda +1)$ $r_3\div (\lambda +3)$  这样的变换.如果作了这种变换，则需对  $\lambda +1 = 0$  （或  $\lambda +3 = 0$  )的情形另作讨论.因此，对含参数的矩阵作初等变换较不方便

由定理3容易得出线性方程组理论中两个最基本的定理，这就是

定理4  $n$  元齐次线性方程组  $Ax = 0$  有非零解的充分必要条件是  $R(A) < n$ .

定理5 线性方程组  $Ax = b$  有解的充分必要条件是  $R(A) = R(A, b)$ .

显然，定理4是定理3（iii）的特殊情形，而定理5就是定理3（i）

为了下一章论述的需要，下面把定理5推广到矩阵方程

定理6 矩阵方程  $AX = B$  有解的充分必要条件是  $R(A) = R(A,B)$

证设  $A$  为  $m\times n$  矩阵，  $\pmb{B}$  为  $m\times l$  矩阵，则  $X$  为  $n\times l$  矩阵.把  $X$  和  $\pmb{B}$  按列分块，记为

$$
X = \left(x _ {1}, x _ {2}, \dots , x _ {l}\right), B = \left(b _ {1}, b _ {2}, \dots , b _ {l}\right),
$$

则矩阵方程  $AX = B$  等价于  $l$  个向量方程

$$
A x _ {i} = b _ {i} \quad (i = 1, 2, \dots , l).
$$

又，设  $R(A) = r$  ，且  $\pmb{A}$  的行最简形矩阵为  $\widetilde{A}$  ，则  $\widetilde{A}$  有  $r$  个非零行，且  $\widetilde{A}$  的后 $m - r$  行全为零行．再设

$$
(A, B) = (A, b _ {1}, b _ {2}, \dots , b _ {l}) \sim (\widetilde {A}, \widetilde {b} _ {1}, \widetilde {b} _ {2}, \dots , \widetilde {b} _ {l}),
$$

从而

$$
\left(A, b _ {i}\right) \sim \left(\widetilde {A}, \bar {b} _ {i}\right) (i = 1, 2, \dots , l).
$$

由上述讨论并依据定理5，可得

$AX = B$  有解  $\Leftrightarrow Ax_{i} = b_{i}$  有解  $(i = 1,2,\dots ,l)$

$$
\Leftrightarrow R (A, b _ {i}) = R (A) (i = 1, 2, \dots , l)
$$

$\Leftrightarrow \bar{b}_i$  的后  $m - r$  个元全为零（ $i = 1,2,\dots,l$ ）

$\Leftrightarrow (\tilde{b}_1,\tilde{b}_2,\dots ,\tilde{b}_l)$  的后  $m - r$  行全为零行

$$
\Leftrightarrow R (A, B) = r = R (A).
$$

证毕

利用定理6，容易得出矩阵的秩的性质7，即

定理7 设  $AB = C$ ，则  $R(C) \leqslant \min \{R(A), R(B)\}$ .

证 因  $AB = C$  ，知矩阵方程  $AX = C$  有解  $X = B$  ，于是据定理6有  $R(A) = R(A, C)$  而  $R(C) \leqslant R(A, C)$  ，因此  $R(C) \leqslant R(A)$

又  $B^{\mathrm{T}}A^{\mathrm{T}} = C^{\mathrm{T}}$  ，由上段证明知有  $R(C^{\mathrm{T}})\leqslant R(B^{\mathrm{T}})$  ，即  $R(C)\leqslant R(B)$

综合便得  $R(C)\leqslant \min \{R(A),R(B)\}$

证毕

定理6和定理7的应用，我们在下一章中讨论

# 习题三

1. 用初等行变换把下列矩阵化为行最简形矩阵：

(1)  $\left( \begin{array}{cccc}1 & 0 & 2 & -1\\ 2 & 0 & 3 & 1\\ 3 & 0 & 4 & 3 \end{array} \right);$

(2)  $\left( \begin{array}{rrrr}0 & 2 & -3 & 1\\ 0 & 3 & -4 & 3\\ 0 & 4 & -7 & -1 \end{array} \right);$

(3)  $\left( \begin{array}{rrrrr}1 & -1 & 3 & -4 & 3\\ 3 & -3 & 5 & -4 & 1\\ 2 & -2 & 3 & -2 & 0\\ 3 & -3 & 4 & -2 & -1 \end{array} \right);$

(4)  $\begin{pmatrix} 2 & 3 & 1 & -3 & -7 \\ 1 & 2 & 0 & -2 & -4 \\ 3 & -2 & 8 & 3 & 0 \\ 2 & -3 & 7 & 4 & 3 \end{pmatrix}$ .

2. 设  $A = \begin{pmatrix} 1 & 2 & 3 & 4 \\ 2 & 3 & 4 & 5 \\ 5 & 4 & 3 & 2 \end{pmatrix}$ , 求一个可逆矩阵  $P$ , 使  $PA$  为行最简形矩阵.

3.设  $A = \left( \begin{array}{rrr} - 5 & 3 & 1\\ 2 & -1 & 1 \end{array} \right)$

（1）求可逆矩阵  $P$  ，使  $PA$  为行最简形矩阵；

（2）求一个可逆矩阵  $Q$  ，使  $\boldsymbol{QA}^{\mathrm{T}}$  为行最简形矩阵.

4. 试利用矩阵的初等变换，求下列方阵的逆矩阵：

(1)  $\left( \begin{array}{lll}3 & 2 & 1\\ 3 & 1 & 5\\ 3 & 2 & 3 \end{array} \right);$

(2)  $\left( \begin{array}{rrrr}3 & -2 & 0 & -1\\ 0 & 2 & 2 & 1\\ 1 & -2 & -3 & -2\\ 0 & 1 & 2 & 1 \end{array} \right).$

5. 试利用矩阵的初等行变换, 求解第2章习题二第15题之(2).

6.（1）设  $A = \begin{pmatrix} 4 & 1 & -2\\ 2 & 2 & 1\\ 3 & 1 & -1 \end{pmatrix} ,B = \begin{pmatrix} 1 & -3\\ 2 & 2\\ 3 & -1 \end{pmatrix}$  求  $X$  使  $AX = B$

(2) 设  $A = \left( \begin{array}{rrr}0 & 2 & 1\\ 2 & -1 & 3\\ -3 & 3 & -4 \end{array} \right), B = \left( \begin{array}{rrr}1 & 2 & 3\\ 2 & -3 & 1 \end{array} \right)$ , 求  $X$  使  $XA = B$ ;

（3）设  $A = \left( \begin{array}{rrr}1 & -1 & 0\\ 0 & 1 & -1\\ -1 & 0 & 1 \end{array} \right),AX = 2X + A$  ，求  $X$

7. 在秩是  $r$  的矩阵中，有没有等于 0 的  $r-1$  阶子式？有没有等于 0 的  $r$  阶子式？

8. 从矩阵  $A$  中划去一行得到矩阵  $B$ , 问  $A, B$  的秩的关系怎样?

9. 求作一个秩是 4 的方阵, 它的两个行向量是

$$
(1, 0, 1, 0, 0), (1, - 1, 0, 0, 0).
$$

10. 求下列矩阵的秩：

(1)  $\left( \begin{array}{rrrr}3 & 1 & 0 & 2\\ 1 & -1 & 2 & -1\\ 1 & 3 & -4 & 4 \end{array} \right);$

(2)  $\left( \begin{array}{rrrrr}3 & 2 & -1 & -3 & -1\\ 2 & -1 & 3 & 1 & -3\\ 7 & 0 & 5 & -1 & -8 \end{array} \right);$

(3)  $\left( \begin{array}{ccccc}2 & 1 & 8 & 3 & 7\\ 2 & -3 & 0 & 7 & -5\\ 3 & -2 & 5 & 8 & 0\\ 1 & 0 & 3 & 2 & 0 \end{array} \right).$

11. 设  $A, B$  都是  $m \times n$  矩阵，证明  $A \sim B$  的充分必要条件是  $R(A) = R(B)$ .

12.设  $A = \left( \begin{array}{rrr}1 & -2 & 3k\\ -1 & 2k & -3\\ k & -2 & 3 \end{array} \right)$  ，问  $k$  为何值，可使

(1)  $R(A) = 1$

(2)  $R(A) = 2$

(3)  $R(A) = 3$ .

13. 求解下列齐次线性方程组：

(1)  $\left\{ \begin{array}{l} x_{1} + x_{2} + 2x_{3} - x_{4} = 0, \\ 2x_{1} + x_{2} + x_{3} - x_{4} = 0, \\ 2x_{1} + 2x_{2} + x_{3} + 2x_{4} = 0; \end{array} \right.$

(2)  $\left\{ \begin{array}{l} x_{1} + 2x_{2} + x_{3} - x_{4} = 0, \\ 3x_{1} + 6x_{2} - x_{3} - 3x_{4} = 0, \\ 5x_{1} + 10x_{2} + x_{3} - 5x_{4} = 0; \end{array} \right.$

(3)  $\left\{ \begin{array}{l} 2x_{1} + 3x_{2} - x_{3} - 7x_{4} = 0, \\ 3x_{1} + x_{2} + 2x_{3} - 7x_{4} = 0, \\ 4x_{1} + x_{2} - 3x_{3} + 6x_{4} = 0, \\ x_{1} - 2x_{2} + 5x_{3} - 5x_{4} = 0; \end{array} \right.$

(4)  $\left\{ \begin{array}{l} 3x_{1} + 4x_{2} - 5x_{3} + 7x_{4} = 0, \\ 2x_{1} - 3x_{2} + 3x_{3} - 2x_{4} = 0, \\ 4x_{1} + 11x_{2} - 13x_{3} + 16x_{4} = 0, \\ 7x_{1} - 2x_{2} + x_{3} + 3x_{4} = 0. \end{array} \right.$

14. 求解下列非齐次线性方程组：

(1)  $\left\{ \begin{array}{l} 4x_{1} + 2x_{2} - x_{3} = 2, \\ 3x_{1} - x_{2} + 2x_{3} = 10, \\ 11x_{1} + 3x_{2} = 8; \end{array} \right.$

(2)  $\left\{ \begin{array}{l} 2x + 3y + z = 4, \\ x - 2y + 4z = -5, \\ 3x + 8y - 2z = 13, \\ 4x - y + 9z = -6; \end{array} \right.$

(3)  $\left\{ \begin{array}{l} 2x + y - z + w = 1, \\ 4x + 2y - 2z + w = 2, \\ 2x + y - z - w = 1; \end{array} \right.$

(4)  $\left\{ \begin{array}{l} 2x + y - z + w = 1, \\ 3x - 2y + z - 3w = 4, \\ x + 4y - 3z + 5w = -2. \end{array} \right.$

15. 写出一个以

$$
\boldsymbol {x} = c _ {1} \left( \begin{array}{c} 2 \\ - 3 \\ 1 \\ 0 \end{array} \right) + c _ {2} \left( \begin{array}{c} - 2 \\ 4 \\ 0 \\ 1 \end{array} \right)
$$

为通解的齐次线性方程组

16. 设有线性方程组

$$
\left( \begin{array}{c c c} 1 & \lambda - 1 & - 2 \\ 0 & \lambda - 2 & \lambda + 1 \\ 0 & 0 & 2 \lambda + 1 \end{array} \right) \left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \end{array} \right) = \left( \begin{array}{l} 1 \\ 3 \\ 5 \end{array} \right),
$$

问  $\lambda$  为何值时（1）有惟一解；（2）无解；（3）有无限多解？并在有无限多解时求其通解

17.  $\lambda$  取何值时，非齐次线性方程组

$$
\left\{ \begin{array}{l} \lambda x _ {1} + x _ {2} + x _ {3} = 1, \\ x _ {1} + \lambda x _ {2} + x _ {3} = \lambda , \\ x _ {1} + x _ {2} + \lambda x _ {3} = \lambda^ {2} \end{array} \right.
$$

（1）有惟一解；（2）无解；（3）有无限多个解？并在有无限多解时求其通解.

18. 非齐次线性方程组

$$
\left\{ \begin{array}{r l} - 2 x _ {1} + x _ {2} + x _ {3} = - 2, \\ x _ {1} - 2 x _ {2} + x _ {3} = \lambda , \\ x _ {1} + x _ {2} - 2 x _ {3} = \lambda^ {2} \end{array} \right.
$$

当  $\lambda$  取何值时有解？并求出它的通解

19. 设

$$
\left\{ \begin{array}{r l} (2 - \lambda) x _ {1} + & 2 x _ {2} - 2 x _ {3} = 1, \\ 2 x _ {1} + (5 - \lambda) x _ {2} - & 4 x _ {3} = 2, \\ - 2 x _ {1} - & 4 x _ {2} + (5 - \lambda) x _ {3} = - \lambda - 1, \end{array} \right.
$$

问  $\lambda$  为何值时，此方程组有惟一解、无解或有无限多解？并在有无限多解时求其通解.

20. 证明  $R(A) = 1$  的充分必要条件是存在非零列向量  $\pmb{a}$  及非零行向量  $\pmb{b}^{\mathrm{T}}$  ，使  $A = ab^{\mathrm{T}}$

21. 设  $A$  为列满秩矩阵,  $AB = C$ , 证明线性方程  $Bx = 0$  与  $Cx = 0$  同解.

22. 设  $A$  为  $m \times n$  矩阵，证明方程  $AX = E_{m}$  有解的充分必要条件是  $R(A) = m$ .

# 第4章 向量组的线性相关性

# §1 向量组及其线性组合

第2章中我们已经介绍过向量的概念，现再叙述如下：

定义1  $n$  个有次序的数  $a_1, a_2, \dots, a_n$  所组成的数组称为  $n$  维向量，这  $n$  个数称为该向量的  $n$  个分量，第  $i$  个数  $a_i$  称为第  $i$  个分量.

分量全为实数的向量称为实向量，分量为复数的向量称为复向量.本书中除特别指明者外，一般只讨论实向量

$n$  维向量可写成一行，也可写成一列. 按第2章中的规定，分别称为行向量和列向量，也就是行矩阵和列矩阵，并规定行向量与列向量都按矩阵的运算规则进行运算. 因此， $n$  维列向量

$$
\boldsymbol {a} = \left( \begin{array}{c} a _ {1} \\ a _ {2} \\ \vdots \\ a _ {n} \end{array} \right)
$$

与  $n$  维行向量

$$
\boldsymbol {a} ^ {\mathrm {T}} = \left(a _ {1}, a _ {2}, \dots , a _ {n}\right)
$$

总看做是两个不同的向量（按定义1，  $a$  与  $\boldsymbol{a}^{\mathrm{T}}$  应是同一个向量）

本书中，列向量用黑体小写字母  $a, b, \alpha, \beta$  等表示，行向量则用  $a^{\mathrm{T}}, b^{\mathrm{T}}, \alpha^{\mathrm{T}}, \beta^{\mathrm{T}}$  等表示. 所讨论的向量在没有指明是行向量还是列向量时，都当作列向量.

在解析几何中，我们把“既有大小又有方向的量”叫做向量，并把可随意平行移动的有向线段作为向量的几何形象。在引进坐标系以后，这种向量就有了坐标表示式——三个有次序的实数，也就是本书中的3维向量。因此，当  $n \leqslant 3$  时， $n$  维向量可以把有向线段作为几何形象，但当  $n > 3$  时， $n$  维向量就不再有这种几何形象，只是沿用一些几何术语罢了。

几何中，“空间”通常是作为点的集合，即构成“空间”的元素是点，这样的空间叫做点空间.我们把3维向量的全体所组成的集合

$$
\mathbb {R} ^ {3} = \left\{r = (x, y, z) ^ {\mathrm {T}} | x, y, z \in \mathbb {R} \right\}
$$

叫做3维向量空间.在点空间取定坐标系以后，空间中的点  $P(x,y,z)$  与3维向量  $\boldsymbol {r} = (x,y,z)^{\mathrm{T}}$  之间有一一对应的关系，因此，向量空间可以类比为取定了坐标

系的点空间. 在讨论向量的运算时, 我们把向量看作有向线段; 在讨论向量集时, 则把向量  $\pmb{r}$  看作以  $\pmb{r}$  为向径的点  $P$ , 从而把点  $P$  的轨迹作为向量集的图形. 例如点集

$$
\varPi = \left\{P (x, y, z) \mid a x + b y + c z = d \right\}
$$

是一个平面  $(a,b,c$  不全为0），于是向量集

$$
\left\{\boldsymbol {r} = (x, y, z) ^ {\mathrm {T}} \mid a x + b y + c z = d \right\}
$$

也叫做向量空间  $\mathbb{R}^3$  中的平面，并把  $\varPi$  作为它的图形

类似地，  $n$  维向量的全体所组成的集合

$$
\mathbb {R} ^ {n} = \left\{\boldsymbol {x} = \left(x _ {1}, x _ {2}, \dots , x _ {n}\right) ^ {\mathrm {T}} \mid x _ {1}, x _ {2}, \dots , x _ {n} \in \mathbb {R} \right\}
$$

叫做  $n$  维向量空间.  $n$  维向量的集合

$$
\left\{\boldsymbol {x} = \left(x _ {1}, x _ {2}, \dots , x _ {n}\right) ^ {\mathrm {T}} \mid a _ {1} x _ {1} + a _ {2} x _ {2} + \dots + a _ {n} x _ {n} = b \right\}
$$

叫做  $n$  维向量空间  $\mathbb{R}^n$  中的  $n - 1$  维超平面

若干个同维数的列向量（或同维数的行向量）所组成的集合叫做向量组。例如一个  $m \times n$  矩阵的全体列向量是一个含  $n$  个  $m$  维列向量的向量组，它的全体行向量是一个含  $m$  个  $n$  维行向量的向量组。又如线性方程  $A_{m \times n} x = 0$  的全体解当  $R(A) < n$  时是一个含无限多个  $n$  维列向量的向量组。

下面我们先讨论只含有限个向量的向量组，以后再把讨论的结果推广到含无限多个向量的向量组.

矩阵的列向量组和行向量组都是只含有限个向量的向量组；反之，一个含有限个向量的向量组总可以构成一个矩阵。例如

$m$  个  $n$  维列向量所组成的向量组  $A: a_1, a_2, \dots, a_m$  构成一个  $n \times m$  矩阵

$$
\boldsymbol {A} = \left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \dots , \boldsymbol {a} _ {m}\right);
$$

$m$  个  $n$  维行向量所组成的向量组  $B:\pmb{\beta}_1^{\mathrm{T}},\pmb{\beta}_2^{\mathrm{T}},\dots ,\pmb{\beta}_m^{\mathrm{T}}$  ，构成一个  $m\times n$  矩阵

$$
\boldsymbol {B} = \left( \begin{array}{c} \boldsymbol {\beta} _ {1} ^ {\mathrm {T}} \\ \boldsymbol {\beta} _ {2} ^ {\mathrm {T}} \\ \vdots \\ \boldsymbol {\beta} _ {m} ^ {\mathrm {T}} \end{array} \right).
$$

总之，含有限个向量的有序向量组可以与矩阵一一对应

定义2 给定向量组  $A: a_1, a_2, \dots, a_m$ ，对于任何一组实数  $k_1, k_2, \dots, k_m$ ，表达式

$$
k _ {1} \boldsymbol {a} _ {1} + k _ {2} \boldsymbol {a} _ {2} + \dots + k _ {m} \boldsymbol {a} _ {m}
$$

称为向量组  $A$  的一个线性组合， $k_{1}, k_{2}, \dots, k_{m}$  称为这个线性组合的系数.

给定向量组  $A:a_{1},a_{2},\dots ,a_{m}$  和向量  $\textit{\textbf{b}}$  ，如果存在一组数  $\lambda_1,\lambda_2,\dots ,\lambda_m$  ，使

$$
\boldsymbol {b} = \lambda_ {1} \boldsymbol {a} _ {1} + \lambda_ {2} \boldsymbol {a} _ {2} + \dots + \lambda_ {m} \boldsymbol {a} _ {m},
$$

则向量  $\textit{\textbf{b}}$  是向量组  $A$  的线性组合，这时称向量  $\textit{\textbf{b}}$  能由向量组  $A$  线性表示

向量  $b$  能由向量组  $A$  线性表示，也就是方程组

$$
x _ {1} \boldsymbol {a} _ {1} + x _ {2} \boldsymbol {a} _ {2} + \dots + x _ {m} \boldsymbol {a} _ {m} = \boldsymbol {b}
$$

有解. 由上章定理5, 立即可得

定理1 向量  $\pmb{b}$  能由向量组  $A: a_1, a_2, \dots, a_m$  线性表示的充分必要条件是矩阵  $A = (a_1, a_2, \dots, a_m)$  的秩等于矩阵  $B = (a_1, a_2, \dots, a_m, b)$  的秩.

定义3 设有两个向量组  $A: a_1, a_2, \dots, a_m$  及  $B: b_1, b_2, \dots, b_l$ , 若  $B$  组中的每个向量都能由向量组  $A$  线性表示, 则称向量组  $B$  能由向量组  $A$  线性表示. 若向量组  $A$  与向量组  $B$  能相互线性表示, 则称这两个向量组等价.

把向量组  $A$  和  $B$  所构成的矩阵依次记作  $A = (a_{1}, a_{2}, \dots, a_{m})$  和  $B = (b_{1}, b_{2}, \dots, b_{l})$ ，向量组  $B$  能由向量组  $A$  线性表示，即对每个向量  $b_{j} (j = 1, 2, \dots, l)$  存在数  $k_{1j}, k_{2j}, \dots, k_{mj}$ ，使

$$
\boldsymbol {b} _ {j} = k _ {1 j} \boldsymbol {a} _ {1} + k _ {2 j} \boldsymbol {a} _ {2} + \dots + k _ {m j} \boldsymbol {a} _ {m} = (\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \dots , \boldsymbol {a} _ {m}) \left( \begin{array}{c} k _ {1 j} \\ k _ {2 j} \\ \vdots \\ k _ {m j} \end{array} \right),
$$

从而

$$
\left(\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}, \dots , \boldsymbol {b} _ {l}\right) = \left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \dots , \boldsymbol {a} _ {m}\right) \left( \begin{array}{c c c c} k _ {1 1} & k _ {1 2} & \dots & k _ {1 l} \\ k _ {2 1} & k _ {2 2} & \dots & k _ {2 l} \\ \vdots & \vdots & & \vdots \\ k _ {m 1} & k _ {m 2} & \dots & k _ {m l} \end{array} \right),
$$

这里，矩阵  $K_{m\times l} = (k_{ij})$  称为这一线性表示的系数矩阵

由此可知，若  $C_{m\times n} = A_{m\times l}B_{l\times n}$  ，则矩阵  $\pmb{c}$  的列向量组能由矩阵  $\mathbf{A}$  的列向量组线性表示，  $\pmb{B}$  为这一表示的系数矩阵：

$$
\left(\boldsymbol {c} _ {1}, \boldsymbol {c} _ {2}, \dots , \boldsymbol {c} _ {n}\right) = \left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \dots , \boldsymbol {a} _ {l}\right) \left( \begin{array}{c c c c} b _ {1 1} & b _ {1 2} & \dots & b _ {1 n} \\ b _ {2 1} & b _ {2 2} & \dots & b _ {2 n} \\ \vdots & \vdots & & \vdots \\ b _ {l 1} & b _ {l 2} & \dots & b _ {l n} \end{array} \right);
$$

同时，  $C$  的行向量组能由  $\pmb{B}$  的行向量组线性表示，  $\mathbf{A}$  为这一表示的系数矩阵：

$$
\left( \begin{array}{l} \boldsymbol {\gamma} _ {1} ^ {\mathrm {T}} \\ \boldsymbol {\gamma} _ {2} ^ {\mathrm {T}} \\ \vdots \\ \boldsymbol {\gamma} _ {m} ^ {\mathrm {T}} \end{array} \right) = \left( \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 l} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 l} \\ \vdots & \vdots & & \vdots \\ a _ {m 1} & a _ {m 2} & \dots & a _ {m l} \end{array} \right) \left( \begin{array}{l} \boldsymbol {\beta} _ {1} ^ {\mathrm {T}} \\ \boldsymbol {\beta} _ {2} ^ {\mathrm {T}} \\ \vdots \\ \boldsymbol {\beta} _ {l} ^ {\mathrm {T}} \end{array} \right).
$$

设矩阵  $A$  与  $B$  行等价，即矩阵  $A$  经初等行变换变成矩阵  $B$  ，则  $B$  的每个行向量都是  $A$  的行向量组的线性组合，即  $B$  的行向量组能由  $A$  的行向量组线性表示.由于初等变换可逆，知矩阵  $B$  亦可经初等行变换变为  $A$  ，从而  $A$  的行向量组也能由  $B$  的行向量组线性表示.于是  $A$  的行向量组与  $B$  的行向量组等价.

类似可知，若矩阵  $A$  与  $B$  列等价，则  $A$  的列向量组与  $B$  的列向量组等价.

向量组的线性组合、线性表示及等价等概念，也可移用于线性方程组：对方程组  $A$  的各个方程作线性运算所得到的一个方程就称为方程组  $A$  的一个线性组合；若方程组  $B$  的每个方程都是方程组  $A$  的线性组合，就称方程组  $B$  能由方程组  $A$  线性表示，这时方程组  $A$  的解一定是方程组  $B$  的解；若方程组  $A$  与方程组  $B$  能相互线性表示，就称这两个方程组可互推，可互推的线性方程组一定同解。

按定义3，向量组  $B: b_{1}, b_{2}, \dots, b_{l}$  能由向量组  $A: a_{1}, a_{2}, \dots, a_{m}$  线性表示，其含义是存在矩阵  $K_{m \times l}$ ，使  $(b_{1}, \dots, b_{l}) = (a_{1}, \dots, a_{m}) K$ ，也就是矩阵方程

$$
\left(a _ {1}, a _ {2}, \dots , a _ {m}\right) X = \left(b _ {1}, b _ {2}, \dots , b _ {l}\right)
$$

有解. 由上章定理6, 立即可得

定理2 向量组  $B: b_{1}, b_{2}, \dots, b_{l}$  能由向量组  $A: a_{1}, a_{2}, \dots, a_{m}$  线性表示的充分必要条件是矩阵  $A = (a_{1}, a_{2}, \dots, a_{m})$  的秩等于矩阵  $(A, B) = (a_{1}, \dots, a_{m}, b_{1}, \dots, b_{l})$  的秩，即  $R(A) = R(A, B)$ .

推论 向量组  $A: a_{1}, a_{2}, \dots, a_{m}$  与向量组  $B: b_{1}, b_{2}, \dots, b_{l}$  等价的充分必要条件是

$$
R (\boldsymbol {A}) = R (\boldsymbol {B}) = R (\boldsymbol {A}, \boldsymbol {B}),
$$

其中  $A$  和  $B$  是向量组  $A$  和  $B$  所构成的矩阵

证 因向量组  $A$  与向量组  $B$  能相互线性表示，依据定理2，知它们等价的充分必要条件是

$$
R (A) = R (A, B) \quad \text {且} \quad R (B) = R (B, A),
$$

而  $R(A,B) = R(B,A)$  ，合起来即得充分必要条件为

$$
R (\boldsymbol {A}) = R (\boldsymbol {B}) = R (\boldsymbol {A}, \boldsymbol {B}). \quad \text {证 毕}
$$

例1设

$$
\boldsymbol {a} _ {1} = \left( \begin{array}{l} 1 \\ 1 \\ 2 \\ 2 \end{array} \right), \boldsymbol {a} _ {2} = \left( \begin{array}{l} 1 \\ 2 \\ 1 \\ 3 \end{array} \right), \boldsymbol {a} _ {3} = \left( \begin{array}{l} 1 \\ - 1 \\ 4 \\ 0 \end{array} \right), \boldsymbol {b} = \left( \begin{array}{l} 1 \\ 0 \\ 3 \\ 1 \end{array} \right),
$$

证明向量  $\pmb{b}$  能由向量组  $a_1, a_2, a_3$  线性表示，并求出表示式

解 根据定理1, 要证矩阵  $A = (a_{1}, a_{2}, a_{3})$  与  $B = (A, b)$  的秩相等. 为此, 把  $B$  化成行最简形矩阵:

$$
\boldsymbol {B} = \left( \begin{array}{l l l l} 1 & 1 & 1 & 1 \\ 1 & 2 & - 1 & 0 \\ 2 & 1 & 4 & 3 \\ 2 & 3 & 0 & 1 \end{array} \right) \xlongequal {r _ {2} - r _ {1}} \left( \begin{array}{l l l l} 1 & 1 & 1 & 1 \\ 0 & 1 & - 2 & - 1 \\ 0 & - 1 & 2 & 1 \\ 0 & 1 & - 2 & - 1 \end{array} \right) \quad \sim \left( \begin{array}{l l l l} 1 & 0 & 3 & 2 \\ 0 & 1 & - 2 & - 1 \\ 0 & 0 & 0 & 0 \\ 0 & 0 & 0 & 0 \end{array} \right),
$$

可见，  $R(A) = R(B)$  ，因此，向量  $\textit{\textbf{b}}$  能由向量组  $a_1,a_2,a_3$  线性表示

由上述行最简形矩阵，可得方程  $(a_{1}, a_{2}, a_{3})\left( \begin{array}{l} x_{1} \\ x_{2} \\ x_{3} \end{array} \right) = b$  的通解为

$$
\left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \end{array} \right) = c \left( \begin{array}{c} - 3 \\ 2 \\ 1 \end{array} \right) + \left( \begin{array}{c} 2 \\ - 1 \\ 0 \end{array} \right) = \left( \begin{array}{c} - 3 c + 2 \\ 2 c - 1 \\ c \end{array} \right),
$$

其中  $c$  可任意取值，从而得表示式

$$
\boldsymbol {b} = \left(a _ {1}, a _ {2}, a _ {3}\right) \left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \end{array} \right) = (- 3 c + 2) \boldsymbol {a} _ {1} + (2 c - 1) \boldsymbol {a} _ {2} + c \boldsymbol {a} _ {3}.
$$

例2 设

$$
\boldsymbol {a} _ {1} = \left( \begin{array}{r} 1 \\ - 1 \\ 1 \\ - 1 \end{array} \right), \boldsymbol {a} _ {2} = \left( \begin{array}{r} 3 \\ 1 \\ 1 \\ 3 \end{array} \right), \boldsymbol {b} _ {1} = \left( \begin{array}{r} 2 \\ 0 \\ 1 \\ 1 \end{array} \right), \boldsymbol {b} _ {2} = \left( \begin{array}{r} 1 \\ 1 \\ 0 \\ 2 \end{array} \right), \boldsymbol {b} _ {3} = \left( \begin{array}{r} 3 \\ - 1 \\ 2 \\ 0 \end{array} \right),
$$

证明向量组  $a_1, a_2$  与向量组  $b_1, b_2, b_3$  等价.

证 记  $A = (a_{1}, a_{2}), B = (b_{1}, b_{2}, b_{3})$ . 根据定理 2 的推论, 只要证  $R(A) = R(B) = R(A, B)$ . 为此把矩阵  $(A, B)$  化成行阶梯形矩阵:

$$
(A, B) = \left( \begin{array}{r r r r r} 1 & 3 & 2 & 1 & 3 \\ - 1 & 1 & 0 & 1 & - 1 \\ 1 & 1 & 1 & 0 & 2 \\ - 1 & 3 & 1 & 2 & 0 \end{array} \right) \quad \sim \quad \left( \begin{array}{r r r r r} 1 & 3 & 2 & 1 & 3 \\ 0 & 4 & 2 & 2 & 2 \\ 0 & - 2 & - 1 & - 1 & - 1 \\ 0 & 6 & 3 & 3 & 3 \end{array} \right) \quad \sim \quad \left( \begin{array}{r r r r r} 1 & 3 & 2 & 1 & 3 \\ 0 & 2 & 1 & 1 & 1 \\ 0 & 0 & 0 & 0 & 0 \\ 0 & 0 & 0 & 0 & 0 \end{array} \right),
$$

可见，  $R(A) = 2,R(A,B) = 2.$

容易看出矩阵  $\pmb{B}$  中有不等于0的2阶子式，故  $R(B)\geqslant 2.$  又

$$
R (\boldsymbol {B}) \leqslant R (\boldsymbol {A}, \boldsymbol {B}) = 2,
$$

于是知  $R(B) = 2$  因此，

$$
R (\boldsymbol {A}) = R (\boldsymbol {B}) = R (\boldsymbol {A}, \boldsymbol {B}),
$$

故向量组  $a_1, a_2$  与向量组  $b_1, b_2, b_3$  等价.

定理3 设向量组  $B: b_1, b_2, \dots, b_l$  能由向量组  $A: a_1, a_2, \dots, a_m$  线性表示，则  $R(b_1, b_2, \dots, b_l) \leqslant R(a_1, a_2, \dots, a_m)$ .

证 记  $A = (a_{1}, a_{2}, \dots, a_{m}), B = (b_{1}, b_{2}, \dots, b_{l})$ . 按定理的条件，根据定理2有  $R(A) = R(A, B)$ ，而  $R(B) \leqslant R(A, B)$ ，因此

$$
R (\textbf {B}) \leqslant R (\textbf {A}).
$$

证毕

前面我们把定理1与上章定理5对应，把定理2与上章定理6对应，而定理3可与上章定理7对应.事实上，按定理3的条件，知有矩阵  $K$  ，使  $B = AK$  ，从而根据上章定理7，即有  $R(B)\leqslant R(A)$

上述各定理之间的对应，其基础是向量组与矩阵的对应，从而有下述对应：

向量组  $B: b_{1}, b_{2}, \dots, b_{l}$  能由向量组  $A: a_{1}, a_{2}, \dots, a_{m}$  线性表示

$\Leftrightarrow$  有矩阵  $K$  ，使  $B = AK$

$\Leftrightarrow$  方程  $AX = B$  有解.

上述对应的三种叙述都可对应到充分必要条件：  $R(A) = R(A,B)$  ，并都有必要条件：  $R(A)\geqslant R(B)$  .这里，第一种可称为几何语言，后两种以及充分必要条件和必要条件则都是矩阵语言.我们要掌握用矩阵语言表述几何问题，还要掌握用几何语言来解释矩阵表述的结论

上一章中把线性方程组写成矩阵形式，通过矩阵的运算求得它的解，还用矩阵的语言给出了线性方程组有解、有惟一解的充分必要条件；本章中将向量组的问题表述成矩阵形式，通过矩阵的运算得出结果，然后把矩阵形式的结果“翻译”成几何问题的结论。这种用矩阵来表述问题，并通过矩阵的运算解决问题的方法，通常叫做矩阵方法，这正是线性代数的基本方法，读者应有意识地去加强这一方法的练习。

例3设  $n$  维向量组  $A:a_{1},a_{2},\dots ,a_{m}$  构成  $n\times m$  矩阵  $A = (a_{1},a_{2},\dots ,a_{m})$  ， $n$

阶单位矩阵  $E = (e_1, e_2, \dots, e_n)$  的列向量叫做  $n$  维单位坐标向量. 证明:  $n$  维单位坐标向量组  $e_1, e_2, \dots, e_n$  能由向量组  $A$  线性表示的充分必要条件是  $R(A) = n$ .

证 根据定理2，向量组  $e_1, e_2, \dots, e_n$  能由向量组  $A$  线性表示的充分必要条件是  $R(A) = R(A, E)$ .

而  $R(A,E)\geqslant R(E) = n$  ，又矩阵  $(A,E)$  含  $n$  行，知  $R(A,E)\leqslant n$  ，合起来有 $R(A,E) = n.$  因此条件  $R(A) = R(A,E)$  就是  $R(A) = n$

本例所证结论用矩阵语言可叙述为

对矩阵  $A_{n\times m}$  ，存在矩阵  $K_{m\times n}$  ，使  $AK = E_{n}$  的充分必要条件是  $R(A) = n$  也可叙述为

矩阵方程  $A_{n\times m}X = E_n$  有解的充分必要条件是  $R(A) = n$  （参见第3章习题三第22题）.

# § 2 向量组的线性相关性

定义4 给定向量组  $A: a_1, a_2, \dots, a_m$ ；如果存在不全为零的数  $k_1, k_2, \dots, k_m$ ，使

$$
k _ {1} \boldsymbol {a} _ {1} + k _ {2} \boldsymbol {a} _ {2} + \dots + k _ {m} \boldsymbol {a} _ {m} = \mathbf {0},
$$

则称向量组  $A$  是线性相关的，否则称它线性无关

说向量组  $a_1, a_2, \dots, a_m$  线性相关，通常是指  $m \geqslant 2$  的情形，但定义4也适用于  $m = 1$  的情形。当  $m = 1$  时，向量组只含一个向量，对于只含一个向量  $a$  的向量组，当  $a = 0$  时是线性相关的，当  $a \neq 0$  时是线性无关的。对于含两个向量  $a_1, a_2$  的向量组，它线性相关的充分必要条件是  $a_1, a_2$  的分量对应成比例，其几何意义是两向量共线。三个向量线性相关的几何意义是三向量共面。

向量组  $A:a_{1},a_{2},\dots ,a_{m}(m\geqslant 2)$  线性相关，也就是在向量组  $A$  中至少有一个向量能由其余  $m - 1$  个向量线性表示.这是因为

如果向量组  $A$  线性相关，则有不全为0的数  $k_{1}, k_{2}, \dots, k_{m}$  使  $k_{1}a_{1} + k_{2}a_{2} + \dots + k_{m}a_{m} = 0$ . 因  $k_{1}, k_{2}, \dots, k_{m}$  不全为0，不妨设  $k_{1} \neq 0$  ，于是便有

$$
\boldsymbol {a} _ {1} = \frac {- 1}{k _ {1}} \left(k _ {2} \boldsymbol {a} _ {2} + \dots + k _ {m} \boldsymbol {a} _ {m}\right),
$$

即  $a_1$  能由  $a_2, \dots, a_m$  线性表示.

如果向量组  $A$  中有某个向量能由其余  $m - 1$  个向量线性表示，不妨设  $\pmb{a}_{m}$  能由  $a_1,\dots ,a_{m - 1}$  线性表示，即有  $\lambda_1,\dots ,\lambda_{m - 1}$  使  $a_{m} = \lambda_{1}a_{1} + \dots +\lambda_{m - 1}a_{m - 1}$  ，于是

$$
\lambda_ {1} a _ {1} + \dots + \lambda_ {m - 1} a _ {m - 1} + (- 1) a _ {m} = 0,
$$

因为  $\lambda_1,\dots ,\lambda_{m - 1}, - 1$  这  $m$  个数不全为0（至少  $-1\neq 0)$  ，所以向量组  $A$  线性相关

向量组的线性相关与线性无关的概念也可移用于线性方程组. 当方程组中有某个方程是其余方程的线性组合时, 这个方程就是多余的, 这时称方程组 (各个方程) 是线性相关的; 当方程组中没有多余方程, 就称该方程组 (各个方程) 线性无关 (或线性独立). 显然, 方程组  $Ax = b$  线性相关的充分必要条件是矩阵  $B = (A, b)$  的行向量组线性相关.

向量组  $A:a_{1},a_{2},\dots ,a_{m}$  构成矩阵  $A = (a_{1},a_{2},\dots ,a_{m})$  ，向量组  $A$  线性相关，就是齐次线性方程组

$$
x _ {1} a _ {1} + x _ {2} a _ {2} + \dots + x _ {m} a _ {m} = 0,
$$

即  $Ax = 0$  有非零解.由上章定理4，立即可得

定理4 向量组  $A: a_1, a_2, \dots, a_m$  线性相关的充分必要条件是它所构成的矩阵  $A = (a_1, a_2, \dots, a_m)$  的秩小于向量个数  $m$ ; 向量组  $A$  线性无关的充分必要条件是  $R(A) = m$ .

例4 试讨论  $n$  维单位坐标向量组的线性相关性

解  $n$  维单位坐标向量组构成的矩阵

$$
E = \left(e _ {1}, e _ {2}, \dots , e _ {n}\right)
$$

是  $n$  阶单位矩阵. 由  $|E| = 1 \neq 0$ , 知  $R(E) = n$ , 即  $R(E)$  等于向量组中向量个数, 故由定理4知此向量组是线性无关的.

例5 已知

$$
\boldsymbol {a} _ {1} = \left( \begin{array}{l} 1 \\ 1 \\ 1 \end{array} \right), \boldsymbol {a} _ {2} = \left( \begin{array}{l} 0 \\ 2 \\ 5 \end{array} \right), \boldsymbol {a} _ {3} = \left( \begin{array}{l} 2 \\ 4 \\ 7 \end{array} \right),
$$

试讨论向量组  $a_1, a_2, a_3$  及向量组  $a_1, a_2$  的线性相关性.

解 对矩阵  $(a_{1}, a_{2}, a_{3})$  施行初等行变换变成行阶梯形矩阵，即可同时看出矩阵  $(a_{1}, a_{2}, a_{3})$  及  $(a_{1}, a_{2})$  的秩，利用定理4即可得出结论.

$$
\left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \boldsymbol {a} _ {3}\right) = \left( \begin{array}{l l l} 1 & 0 & 2 \\ 1 & 2 & 4 \\ 1 & 5 & 7 \end{array} \right) \xrightarrow [ r _ {3} - r _ {1} ]{r _ {2} - r _ {1}} \left( \begin{array}{l l l} 1 & 0 & 2 \\ 0 & 2 & 2 \\ 0 & 5 & 5 \end{array} \right) \xlongequal {r _ {3} - \frac {5}{2} r _ {2}} \left( \begin{array}{l l l} 1 & 0 & 2 \\ 0 & 2 & 2 \\ 0 & 0 & 0 \end{array} \right),
$$

可见  $R(a_{1},a_{2},a_{3}) = 2$  ，故向量组  $a_1,a_2,a_3$  线性相关；同时可见  $R(a_{1},a_{2}) = 2$  ，故向量组  $a_1,a_2$  线性无关.

例6已知向量组  $a_1,a_2,a_3$  线性无关，  $b_{1} = a_{1} + a_{2},b_{2} = a_{2} + a_{3},b_{3} = a_{3} + a_{1}$  ，试证向量组  $b_{1},b_{2},b_{3}$  线性无关.

证1 设有  $x_{1}, x_{2}, x_{3}$  使

$$
x _ {1} \boldsymbol {b} _ {1} + x _ {2} \boldsymbol {b} _ {2} + x _ {3} \boldsymbol {b} _ {3} = 0,
$$

即

$$
x _ {1} \left(\boldsymbol {a} _ {1} + \boldsymbol {a} _ {2}\right) + x _ {2} \left(\boldsymbol {a} _ {2} + \boldsymbol {a} _ {3}\right) + x _ {3} \left(\boldsymbol {a} _ {3} + \boldsymbol {a} _ {1}\right) = \mathbf {0},
$$

亦即

$$
\left(x _ {1} + x _ {3}\right) \boldsymbol {a} _ {1} + \left(x _ {1} + x _ {2}\right) \boldsymbol {a} _ {2} + \left(x _ {2} + x _ {3}\right) \boldsymbol {a} _ {3} = \mathbf {0},
$$

因  $a_1, a_2, a_3$  线性无关，故有

$$
\left\{ \begin{array}{l} x _ {1} + x _ {3} = 0, \\ x _ {1} + x _ {2} = 0, \\ x _ {2} + x _ {3} = 0, \end{array} \right.
$$

由于此方程组的系数矩阵

$$
\boldsymbol {K} = \left( \begin{array}{c c c} 1 & 0 & 1 \\ 1 & 1 & 0 \\ 0 & 1 & 1 \end{array} \right)
$$

的行列式  $|K| = 2 \neq 0$  ，故方程组只有零解  $x_{1} = x_{2} = x_{3} = 0$  ，所以向量组  $b_{1}, b_{2}, b_{3}$  线性无关.

证2 把已知的三个向量等式写成一个矩阵等式

$$
\left(\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}, \boldsymbol {b} _ {3}\right) = \left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \boldsymbol {a} _ {3}\right) \left( \begin{array}{l l l} 1 & 0 & 1 \\ 1 & 1 & 0 \\ 0 & 1 & 1 \end{array} \right),
$$

记作  $B = AK$ . 设  $Bx = 0$ ，以  $B = AK$  代入得  $A(Kx) = 0$ . 因为矩阵  $A$  的列向量组线性无关，根据向量组线性无关的定义，知  $Kx = 0$ . 又因  $|K| = 2 \neq 0$ ，知方程  $Kx = 0$  只有零解  $x = 0$ . 所以矩阵  $B$  的列向量组  $b_{1}, b_{2}, b_{3}$  线性无关.

证3 把已知条件合写成

$$
\left(\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}, \boldsymbol {b} _ {3}\right) = \left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \boldsymbol {a} _ {3}\right) \left( \begin{array}{l l l} 1 & 0 & 1 \\ 1 & 1 & 0 \\ 0 & 1 & 1 \end{array} \right),
$$

记作  $B = AK$  因  $|K| = 2\neq 0$  ，知  $\kappa$  可逆，根据上章所述矩阵秩的性质  $④$  知  $R(B) = R(A)$

因为  $A$  的列向量组线性无关，根据定理4知  $R(A) = 3$  ，从而  $R(B) = 3$  ，再由定理4知  $B$  的3个列向量线性无关，即  $b_{1}, b_{2}, b_{3}$  线性无关.

本例给出三种证法，这三种证法都是常用的。证1是按线性相关性的定义，通过向量的运算得到以  $K$  为系数矩阵的齐次方程，再把问题转化为它只有零解；证2和证3都首先把已知三个向量等式合并成矩阵等式，立即得到矩阵  $K$ ；之后，证2把证明向量组线性无关转化为证明齐次方程没有非零解，因而去考察方程  $Bx = 0$ ，证3用了矩阵的秩的有关知识，还用了定理4，从而可以不涉及线性方程而直接证得结论。

线性相关性是向量组的一个重要性质，下面介绍与之有关的一些简单的结论

定理5（1）若向量组  $A:a_{1},\dots ,a_{m}$  线性相关，则向量组  $B:a_{1},\dots ,a_{m},a_{m + 1}$  也线性相关.反之，若向量组  $B$  线性无关，则向量组  $A$  也线性无关

（2） $m$  个  $n$  维向量组成的向量组，当维数  $n$  小于向量个数  $m$  时一定线性相关. 特别地  $n + 1$  个  $n$  维向量一定线性相关

（3）设向量组  $A:a_{1},a_{2},\dots ,a_{m}$  线性无关，而向量组  $B:a_{1},\dots ,a_{m},b$  线性相关，则向量  $\textit{\textbf{b}}$  必能由向量组  $A$  线性表示，且表示式是惟一的

证 这些结论都可利用定理4来证明

（1）记  $A = (a_{1},\dots ,a_{m}),B = (a_{1},\dots ,a_{m},a_{m + 1})$  ，有  $R(B)\leqslant R(A) + 1.$  因向量组  $A$  线性相关，故根据定理4，有  $R(A) <   m$  ，从而  $R(B)\leqslant R(A) + 1 <   m + 1$  ，因此根据定理4知向量组  $B$  线性相关.

结论（1）是对向量组增加1个向量而言的，增加多个向量结论也仍然成立即设向量组  $A$  是向量组  $B$  的一部分（这时称向量组  $A$  是向量组  $B$  的部分组），于是结论（1）可一般地叙述为：一个向量组若有线性相关的部分组，则该向量组线性相关.特别地，含零向量的向量组必线性相关.一个向量组若线性无关，则它的任何部分组都线性无关

(2)  $m$  个  $n$  维向量  $a_1, a_2, \dots, a_m$  构成矩阵  $A_{n \times m} = (a_1, a_2, \dots, a_m)$ , 有  $R(A) \leqslant n$ . 当  $n < m$  时, 有  $R(A) < m$ , 故  $m$  个向量  $a_1, a_2, \dots, a_m$  线性相关.

（3）记  $A = (a_{1},\dots ,a_{m}),B = (a_{1},\dots ,a_{m},b)$  ，有  $R(A)\leqslant R(B)$  .因向量组  $A$  线性无关，有  $R(A) = m$  ；因向量组  $B$  线性相关，有  $R(B) <   m + 1.$  所以  $m\leqslant R(B) <   m+$  1，即有  $R(\pmb {B}) = m$

由  $R(A) = R(B) = m$  ，根据上章定理3，知方程组

$$
(a _ {1}, \dots , a _ {m}) x = b
$$

有惟一解，即向量  $\pmb{b}$  能由向量组  $A$  线性表示，且表示式是惟一的. 证毕

例7设向量组  $a_1,a_2,a_3$  线性相关，向量组  $a_{2},a_{3},a_{4}$  线性无关，证明：

（1）  $a_1$  能由  $a_2, a_3$  线性表示；

(2)  $a_4$  不能由  $a_1, a_2, a_3$  线性表示.

证（1）因  $a_2, a_3, a_4$  线性无关，由定理5(1)知  $a_2, a_3$  线性无关，而  $a_1, a_2, a_3$  线性相关，由定理5(3)知  $a_1$  能由  $a_2, a_3$  线性表示.

（2）用反证法.假设  $a_4$  能由  $a_1,a_2,a_3$  表示，而由（1）知  $a_1$  能由  $a_2,a_3$  表示，因此  $a_4$  能由  $a_2,a_3$  线性表示，这与  $a_2,a_3,a_4$  线性无关矛盾.故  $a_4$  不能由  $a_1,a_2,$ $a_3$  线性表示.

# § 3 向量组的秩

在上两节的讨论中，向量组只局限于含有限个向量.现在我们将去掉这一限制：向量组可以含无限多个向量

例如

$$
A: \binom {0} {0}, \binom {1} {1}, \binom {2} {2}, \dots , \binom {k} {k}, \dots
$$

与

$$
B: \binom {0} {0}, \binom {1} {2}, \binom {2} {3}, \dots , \binom {k} {k + 1}, \dots
$$

就是这样的向量组. 因为它们都是二维向量组, 由定理5之(2), 知向量组  $A$  或向量组  $B$  中任意三个向量都是线性相关的; 但进一步从线性无关部分组所含向量的个数来看就不一样了: 向量组  $B$  中有含两个向量的线性无关部分组, 如  $\binom{1}{2}, \binom{2}{3}$ ; 但向量组  $A$  中任何含两个向量的部分组都是线性相关的, 换言之,  $A$  组中只有最多含一个向量的线性无关部分组, 而  $B$  组中却有最多含两个向量的线性无关部分组.

上一章中，我们引入了矩阵的最高阶非零子式，并把它的阶数定义为矩阵的秩，它在前两节向量组线性表示和线性相关性的讨论中起了十分重要的作用。现在，按向量组与矩阵的对应，特别把含最多个向量的线性无关部分组与最高阶的非零子式相对应，就可将秩的概念引进向量组。

定义5 设有向量组  $A$  ，如果在  $A$  中能选出  $r$  个向量  $a_1, a_2, \dots, a_r$  ，满足

（i）向量组  $A_0:a_1,a_2,\dots ,a_r$  线性无关；

（ii）向量组  $A$  中任意  $r + 1$  个向量（如果  $A$  中有  $r + 1$  个向量的话）都线性相关，那么称向量组  $A_0$  是向量组  $A$  的一个最大线性无关向量组（简称最大无关组），最大无关组所含向量个数  $r$  称为向量组  $A$  的秩，记作  $R_A$ .

只含零向量的向量组没有最大无关组，规定它的秩为0.

根据定义5，本节一开始给出的向量组  $A$  的秩  $R_{A} = 1$  ，  $\binom{1}{1}$  是它的一个最大无关组；向量组  $B$  的秩  $R_{B} = 2$  ，  $\binom{1}{2},\binom{2}{3}$  是它的一个最大无关组，显然两者的最大无关组都不惟一（甚至都有无限多个）.

若向量组  $A$  线性无关，则  $A$  自身就是它的最大无关组，而其秩就等于它所含向量的个数.

向量组  $A$  和它自己的最大无关组  $A_0$  是等价的. 这是因为  $A_0$  组是  $A$  组的一个部分组, 故  $A_0$  组总能由  $A$  组线性表示 (  $A$  中每个向量都能由  $A$  组表示); 而由定义 5 的条件 (ii) 知, 对于  $A$  中任一向量  $a, r+1$  个向量  $a_1, \cdots, a_r, a$  线性相关, 而  $a_1, \cdots, a_r$  线性无关, 根据定理 5 (3) 知  $a$  能由  $a_1, \cdots, a_r$  线性表示, 即  $A$  组能由  $A_0$  组线性表示. 所以  $A$  组与  $A_0$  组等价.  $n$  维向量组  $A$  可能含有许多个甚至无限多个向量, 但  $A_0$  至多含  $n$  个向量. 用  $A_0$  来“代表”  $A$ , 就把  $A$  组的问题转化为相应的  $A_0$  组的问题了.

上述结论的逆命题也是成立的，即能与向量组自身等价的线性无关部分组一定是最大无关组，现把它作为定理3的推论叙述如下：

推论（最大无关组的等价定义）设向量组  $A_0:a_1,a_2,\dots ,a_r$  是向量组  $A$  的一个部分组，且满足

（i）向量组  $A_0$  线性无关；

（ii）向量组  $A$  的任一向量都能由向量组  $A_0$  线性表示，

那么向量组  $A_0$  便是向量组  $A$  的一个最大无关组

证 只要证向量组  $A$  中任意  $r + 1$  个向量线性相关. 设  $b_{1}, b_{2}, \dots, b_{r + 1}$  是  $A$  中任意  $r + 1$  个向量，由条件（ii）知这  $r + 1$  个向量能由向量组  $A_{0}$  线性表示，从而根据定理3，有

$$
R \left(\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}, \dots , \boldsymbol {b} _ {r + 1}\right) \leqslant R \left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \dots , \boldsymbol {a} _ {r}\right) = r,
$$

再据定理4知  $r + 1$  个向量  $\pmb{b}_1, \pmb{b}_2, \dots, \pmb{b}_{r+1}$  线性相关. 因此向量组  $A_0$  满足定义5所规定的最大无关组的条件. 证毕

下面给出分别按定义5和它的等价定义求向量组的秩的例题

例8 全体  $n$  维向量构成的向量组记作  $\mathbb{R}^n$ ，求  $\mathbb{R}^n$  的一个最大无关组及  $\mathbb{R}^n$  的秩.

解 在例4中，我们证明了  $n$  维单位坐标向量构成的向量组

$$
E: e _ {1}, e _ {2}, \dots , e _ {n}
$$

是线性无关的，又根据定理5的结论（2），知  $\mathbb{R}^n$  中的任意  $n + 1$  个向量都线性相关，因此向量组  $E$  是  $\mathbb{R}^n$  的一个最大无关组，且  $\mathbb{R}^n$  的秩等于  $n$ .

显然，  $\mathbb{R}^n$  的最大无关组很多，任何  $n$  个线性无关的  $n$  维向量都是  $\mathbb{R}^n$  的最大

无关组.

例9 设齐次线性方程组

$$
\left\{ \begin{array}{l} x _ {1} + 2 x _ {2} + x _ {3} - 2 x _ {4} = 0, \\ 2 x _ {1} + 3 x _ {2} - x _ {4} = 0, \\ x _ {1} - x _ {2} - 5 x _ {3} + 7 x _ {4} = 0 \end{array} \right.
$$

的全体解向量构成的向量组为  $S$  ，求  $S$  的秩

解 先解方程，为此把系数矩阵  $A$  化成行最简形矩阵：

$$
\boldsymbol {A} = \left( \begin{array}{c c c c} 1 & 2 & 1 & - 2 \\ 2 & 3 & 0 & - 1 \\ 1 & - 1 & - 5 & 7 \end{array} \right) \xrightarrow [ r _ {3} - r _ {1} ]{r _ {2} - 2 r _ {1}} \left( \begin{array}{c c c c} 1 & 2 & 1 & - 2 \\ 0 & - 1 & - 2 & 3 \\ 0 & - 3 & - 6 & 9 \end{array} \right) \xrightarrow [ r _ {2} \times (- 1) ]{r _ {1} + 2 r _ {2}} \left( \begin{array}{c c c c} 1 & 0 & - 3 & 4 \\ 0 & 1 & 2 & - 3 \\ 0 & 0 & 0 & 0 \end{array} \right),
$$

得

$$
\left\{ \begin{array}{l} x _ {1} = 3 x _ {3} - 4 x _ {4}, \\ x _ {2} = - 2 x _ {3} + 3 x _ {4}, \end{array} \right.
$$

令自由未知数  $x_{3} = c_{1}, x_{4} = c_{2}$ ，得通解

$$
\left( \begin{array}{l} {x _ {1}} \\ {x _ {2}} \\ {x _ {3}} \\ {x _ {4}} \end{array} \right) = c _ {1} \left( \begin{array}{c} {3} \\ {- 2} \\ {1} \\ {0} \end{array} \right) + c _ {2} \left( \begin{array}{c} {- 4} \\ {3} \\ {0} \\ {1} \end{array} \right) (c _ {1}, c _ {2} \text {为 任 意 常 数}),
$$

把上式记作  $x = c_{1}\xi_{1} + c_{2}\xi_{2}$  ，知

$$
S = \left\{\boldsymbol {x} = c _ {1} \boldsymbol {\xi} _ {1} + c _ {2} \boldsymbol {\xi} _ {2} \mid c _ {1}, c _ {2} \in \mathbb {R} \right\},
$$

即  $S$  能由向量组  $\xi_{1},\xi_{2}$  线性表示.又因  $\xi_1,\xi_2$  的四个分量显然不成比例，故  $\xi_1,\xi_2$  线性无关.因此根据最大无关组的等价定义知  $\xi_{1},\xi_{2}$  是  $S$  的最大无关组，从而  $R_{s} = 2$

对于只含有限个  $n$  维向量的向量组  $A: a_1, a_2, \dots, a_m$ ，它可以构成矩阵  $A = (a_1, a_2, \dots, a_m)$ 。把定义5与上章矩阵的最高阶非零子式及矩阵的秩的定义作比较，容易想到向量组  $A$  的秩就等于矩阵  $A$  的秩，即有

定理6 矩阵的秩等于它的列向量组的秩，也等于它的行向量组的秩

证 设  $A = (a_{1}, a_{2}, \dots, a_{m}), R(A) = r$ ，并设  $r$  阶子式  $D_{r} \neq 0$ . 根据定理4，由  $D_{r} \neq 0$  知  $D_{r}$  所在的  $r$  列构成的  $n \times r$  矩阵的秩为  $r$ ，故此  $r$  列线性无关；又由  $A$  中所有  $r + 1$  阶子式均为零，知  $A$  中任意  $r + 1$  个列向量构成的  $n \times (r + 1)$  矩阵的秩  $< r + 1$ ，故此  $r + 1$  列线性相关. 因此  $D_{r}$  所在的  $r$  列是  $A$  的列向量组的一个最大无关组，所以列向量组的秩等于  $r$ .

类似可证矩阵  $A$  的行向量组的秩也等于  $R(A)$

证毕

今后向量组  $a_1, a_2, \dots, a_m$  的秩也记作  $R(a_1, a_2, \dots, a_m)$

从上述证明中可见：若  $D_r$  是矩阵  $\mathbf{A}$  的一个最高阶非零子式，则  $D_r$  所在的  $r$  列即是  $\mathbf{A}$  的列向量组的一个最大无关组， $D_r$  所在的  $r$  行即是  $\mathbf{A}$  的行向量组的一个最大无关组。这一事实在下面的例题中得到应用。

例10 设矩阵

$$
\boldsymbol {A} = \left( \begin{array}{c c c c c} 2 & - 1 & - 1 & 1 & 2 \\ 1 & 1 & - 2 & 1 & 4 \\ 4 & - 6 & 2 & - 2 & 4 \\ 3 & 6 & - 9 & 7 & 9 \end{array} \right),
$$

求矩阵  $A$  的列向量组的一个最大无关组，并把不属于最大无关组的列向量用最大无关组线性表示.

解 对A施行初等行变换变为行阶梯形矩阵(参看第3章§1引例)

$$
A \sim \left( \begin{array}{c c c c c} 1 & 1 & - 2 & 1 & 4 \\ 0 & 1 & - 1 & 1 & 0 \\ 0 & 0 & 0 & 1 & - 3 \\ 0 & 0 & 0 & 0 & 0 \end{array} \right),
$$

知  $R(A) = 3$  ，故列向量组的最大无关组含3个向量.而三个非零行的首非零元在1,2,4三列，故  $a_1,a_2,a_4$  为列向量组的一个最大无关组.

为把  $a_3, a_5$  用  $a_1, a_2, a_4$  线性表示，把  $A$  再变成行最简形矩阵

$$
\begin{array}{r l} \mathbf {A} & \stackrel {\mathrm {r}} {\sim} \left( \begin{array}{c c c c c} 1 & 0 & - 1 & 0 & 4 \\ 0 & 1 & - 1 & 0 & 3 \\ 0 & 0 & 0 & 1 & - 3 \\ 0 & 0 & 0 & 0 & 0 \end{array} \right), \end{array}
$$

把上列行最简形矩阵记作  $B = (b_{1}, b_{2}, b_{3}, b_{4}, b_{5})$ ，由于方程  $Ax = 0$  与  $Bx = 0$  同解，即方程

$$
x _ {1} \boldsymbol {a} _ {1} + x _ {2} \boldsymbol {a} _ {2} + x _ {3} \boldsymbol {a} _ {3} + x _ {4} \boldsymbol {a} _ {4} + x _ {5} \boldsymbol {a} _ {5} = \mathbf {0}
$$

与

$$
x _ {1} \boldsymbol {b} _ {1} + x _ {2} \boldsymbol {b} _ {2} + x _ {3} \boldsymbol {b} _ {3} + x _ {4} \boldsymbol {b} _ {4} + x _ {5} \boldsymbol {b} _ {5} = 0
$$

同解，因此向量  $a_1, a_2, a_3, a_4, a_5$  之间的线性关系与向量  $b_1, b_2, b_3, b_4, b_5$  之间的线性关系是相同的。现在

$$
\boldsymbol {b} _ {3} = \left( \begin{array}{c} - 1 \\ - 1 \\ 0 \\ 0 \end{array} \right) = (- 1) \left( \begin{array}{c} 1 \\ 0 \\ 0 \\ 0 \end{array} \right) + (- 1) \left( \begin{array}{c} 0 \\ 1 \\ 0 \\ 0 \end{array} \right) = - \boldsymbol {b} _ {1} - \boldsymbol {b} _ {2},
$$

$$
\boldsymbol {b} _ {5} = 4 \boldsymbol {b} _ {1} + 3 \boldsymbol {b} _ {2} - 3 \boldsymbol {b} _ {4},
$$

因此

$$
\boldsymbol {a} _ {3} = - \boldsymbol {a} _ {1} - \boldsymbol {a} _ {2}, \quad \boldsymbol {a} _ {5} = 4 \boldsymbol {a} _ {1} + 3 \boldsymbol {a} _ {2} - 3 \boldsymbol {a} _ {4}.
$$

本例的解法表明：如果矩阵  $A_{m \times n}$  与  $B_{l \times n}$  的行向量组等价（这时齐次线性方程组  $Ax = 0$  与  $Bx = 0$  可互推），则方程  $Ax = 0$  与  $Bx = 0$  同解，从而  $A$  的列向量组各向量之间与  $B$  的列向量组各向量之间有相同的线性关系。如果  $B$  是一个行最简形矩阵，则容易看出  $B$  的列向量组各向量之间的线性关系，从而也就得到  $A$  的列向量组各向量之间的线性关系（一个向量组的这种线性关系一般很多，但只要求出这个向量组的最大无关组及不属于最大无关组的向量用最大无关组线性表示的表示式，有了这些，就能推知其余的线性关系）。

依据向量组的秩的定义及定理6可知前面介绍的定理1、2、3、4中出现的矩阵的秩都可改为向量组的秩.例如定理2可叙述为

定理  $2^{\prime}$  向量组  $b_{1}, b_{2}, \dots, b_{l}$  能由向量组  $a_{1}, a_{2}, \dots, a_{m}$  线性表示的充分必要条件是

$$
R \left(a _ {1}, a _ {2}, \dots , a _ {m}\right) = R \left(a _ {1}, \dots , a _ {m}, b _ {1}, \dots , b _ {l}\right).
$$

这里记号  $R(a_{1},a_{2},\dots ,a_{m})$  既可理解为矩阵的秩，也可理解成向量组的秩

前面我们建立定理1、2、3时，限制向量组只含有限个向量，现在我们要去掉这一限制，把定理1、2、3推广到一般情形。推广的方法是利用向量组的最大无关组作过渡。下面仅推广定理3，定理1和2的推广请读者自行完成。

定理  $3^{\prime}$  若向量组  $B$  能由向量组  $A$  线性表示，则  $R_{B} \leqslant R_{A}$

证设  $R_{A} = s,R_{B} = t$  ，并设向量组  $A$  和  $B$  的最大无关组依次为

$$
A _ {0}: a _ {1}, a _ {2}, \dots , a _ {s} \quad \text {和} \quad B _ {0}: b _ {1}, b _ {2}, \dots , b _ {t},
$$

由于向量组  $B_{0}$  能由向量组  $B$  表示，向量组  $B$  能由向量组  $A$  表示，向量组  $A$  能由向量组  $A_{0}$  表示，因此向量组  $B_{0}$  能由向量组  $A_{0}$  表示，根据定理3，有

$$
R \left(\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}, \dots , \boldsymbol {b} _ {t}\right) \leqslant R \left(a _ {1}, a _ {2}, \dots , a _ {s}\right),
$$

即  $t\leqslant s$

证毕

今后，定理3与  $3^{\prime}$  将不加区别，都称定理3.定理1和2与推广后的定理也不加区别.

例11 设向量组  $B$  能由向量组  $A$  线性表示，且它们的秩相等，证明向量组  $A$  与向量组  $B$  等价.

证 设向量组  $A$  和  $B$  合并成向量组  $C$ , 根据定理2, 因  $B$  组能由  $A$  组表示, 故  $R_A = R_C$ , 又已知  $R_B = R_A$ , 故有  $R_A = R_B = R_C$ . 根据定理2的推论, 知  $A$  组与  $B$  组等价.

# § 4 线性方程组的解的结构

在上一章中，我们已经介绍了用矩阵的初等变换解线性方程组的方法，并建立了两个重要定理，即

（1） $n$  个未知数的齐次线性方程组  $Ax = 0$  有非零解的充分必要条件是系数矩阵的秩  $R(A) < n$ .

（2） $n$  个未知数的非齐次线性方程组  $Ax = b$  有解的充分必要条件是系数矩阵  $\mathbf{A}$  的秩等于增广矩阵  $\mathbf{B}$  的秩，且当  $R(A) = R(B) = n$  时方程组有惟一解，当  $R(A) = R(B) = r < n$  时方程组有无限多个解.

下面我们用向量组线性相关性的理论来讨论线性方程组的解. 先讨论齐次线性方程组.

设有齐次线性方程组

$$
\left\{ \begin{array}{l} a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n} = 0, \\ a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n} = 0, \\ \dots \dots \dots \dots \\ a _ {m 1} x _ {1} + a _ {m 2} x _ {2} + \dots + a _ {m n} x _ {n} = 0, \end{array} \right. \tag {1}
$$

记

$$
\boldsymbol {A} = \left( \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {m 1} & a _ {m 2} & \dots & a _ {m n} \end{array} \right), \boldsymbol {x} = \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right),
$$

则（1）式可写成向量方程

$$
A x = 0. \tag {2}
$$

若  $x_{1} = \xi_{11}, x_{2} = \xi_{21}, \dots, x_{n} = \xi_{n1}$  为（1）的解，则

$$
\boldsymbol {x} = \boldsymbol {\xi} _ {1} = \left( \begin{array}{c} \xi_ {1 1} \\ \xi_ {2 1} \\ \vdots \\ \xi_ {n 1} \end{array} \right)
$$

称为方程组（1）的解向量，它也就是向量方程（2）的解

根据向量方程（2），我们来讨论解向量的性质

性质1 若  $x = \xi_{1}, x = \xi_{2}$  为向量方程（2）的解，则  $x = \xi_{1} + \xi_{2}$  也是向量方程（2）的解.

证 只要验证  $x = \xi_{1} + \xi_{2}$  满足方程（2）：

$$
A \left(\xi_ {1} + \xi_ {2}\right) = A \xi_ {1} + A \xi_ {2} = 0 + 0 = 0.
$$

证毕

性质2 若  $x = \xi_{1}$  为向量方程（2）的解， $k$  为实数，则  $x = k\xi_{1}$  也是向量方程（2）的解.

证 只要验证  $x = k\xi$  ，满足向量方程（2）：

$$
A (k \xi_ {1}) = k (A \xi_ {1}) = k 0 = 0.
$$

证毕

把方程(2)的全体解所组成的集合记作  $S$  ，如果能求得解集  $S$  的一个最大无关组  $S_0:\xi_1,\xi_2,\dots ,\xi_t$  ，那么方程(2)的任一解都可由最大无关组  $S_0$  线性表示；另一方面，由上述性质1、2可知，最大无关组  $S_0$  的任何线性组合

$$
\boldsymbol {x} = k _ {1} \boldsymbol {\xi} _ {1} + k _ {2} \boldsymbol {\xi} _ {2} + \dots + k _ {t} \boldsymbol {\xi} _ {t} \quad (k _ {1}, k _ {2}, \dots , k _ {t} \text {为 任 意 实 数})
$$

都是方程(2)的解，因此上式便是方程(2)的通解

齐次线性方程组的解集的最大无关组称为该齐次线性方程组的基础解系. 由上面的讨论可知, 要求齐次线性方程组的通解, 只需求出它的基础解系.

上一章我们用初等变换的方法求线性方程组的通解，下面我们用同一方法来求齐次线性方程组的基础解系.

设方程组(1)的系数矩阵  $A$  的秩为  $r$ ，并不妨设  $A$  的前  $r$  个列向量线性无关，于是  $A$  的行最简形矩阵为

$$
\boldsymbol {B} = \left( \begin{array}{c c c c c c} 1 & \dots & 0 & b _ {1 1} & \dots & b _ {1, n - r} \\ \vdots & & \vdots & \vdots & & \vdots \\ 0 & \dots & 1 & b _ {r 1} & \dots & b _ {r, n - r} \\ 0 & & & \dots & & 0 \\ \vdots & & & & & \vdots \\ 0 & & & \dots & & 0 \end{array} \right),
$$

与  $\pmb{B}$  对应，即有方程组

$$
\left\{ \begin{array}{l} x _ {1} = - b _ {1 1} x _ {r + 1} - \dots - b _ {1, n - r} x _ {n}, \\ \dots \dots \dots \dots \\ x _ {r} = - b _ {r 1} x _ {r + 1} - \dots - b _ {r, n - r} x _ {n}, \end{array} \right. \tag {3}
$$

把  $x_{r + 1},\dots ,x_n$  作为自由未知数，并令它们依次等于  $c_{1},\dots ,c_{n - r}$  ，可得方程组（1）的通解

$$
\left( \begin{array}{c} x _ {1} \\ \vdots \\ x _ {r} \\ x _ {r + 1} \\ x _ {r + 2} \\ \vdots \\ x _ {n} \end{array} \right) = c _ {1} \left( \begin{array}{c} - b _ {1 1} \\ \vdots \\ - b _ {r 1} \\ 1 \\ 0 \\ \vdots \\ 0 \end{array} \right) + c _ {2} \left( \begin{array}{c} - b _ {1 2} \\ \vdots \\ - b _ {r 2} \\ 0 \\ 1 \\ \vdots \\ 0 \end{array} \right) + \dots + c _ {n - r} \left( \begin{array}{c} - b _ {1, n - r} \\ \vdots \\ - b _ {r, n - r} \\ 0 \\ 0 \\ \vdots \\ 1 \end{array} \right).
$$

把上式记作

$$
\boldsymbol {x} = c _ {1} \boldsymbol {\xi} _ {1} + c _ {2} \boldsymbol {\xi} _ {2} + \dots + c _ {n - r} \boldsymbol {\xi} _ {n - r},
$$

可知解集  $S$  中的任一向量  $\pmb{x}$  能由  $\xi_{1},\xi_{2},\dots ,\xi_{n - r}$  线性表示，又因为矩阵  $(\xi_{1},$ $\xi_2,\dots ,\xi_{n - r})$  中有  $n - r$  阶子式  $|E_{n - r}|\neq 0$  ，故  $R(\xi_1,\xi_2,\dots ,\xi_{n - r}) = n - r$  ，所以  $\xi_{1}$ $\xi_2,\dots ,\xi_{n - r}$  线性无关.根据最大无关组的等价定义，即知  $\xi_1,\xi_2,\dots ,\xi_{n - r}$  是解集  $S$  的最大无关组，即  $\xi_1,\xi_2,\dots ,\xi_{n - r}$  是方程组(1)的基础解系

在上面的讨论中，我们先求出齐次线性方程组的通解，再从通解求得基础解系.其实我们也可先求基础解系，再写出通解.这只需在得到方程组（3）以后，令自由未知数  $x_{r + 1},x_{r + 2},\dots ,x_n$  取下列  $n - r$  组数

$$
\left( \begin{array}{c} x _ {r + 1} \\ x _ {r + 2} \\ \vdots \\ x _ {n} \end{array} \right) = \left( \begin{array}{c} 1 \\ 0 \\ \vdots \\ 0 \end{array} \right), \left( \begin{array}{c} 0 \\ 1 \\ \vdots \\ 0 \end{array} \right), \dots , \left( \begin{array}{c} 0 \\ 0 \\ \vdots \\ 1 \end{array} \right),
$$

由（3）即依次可得

$$
\left( \begin{array}{c} x _ {1} \\ \vdots \\ x _ {r} \end{array} \right) = \left( \begin{array}{c} - b _ {1 1} \\ \vdots \\ - b _ {r 1} \end{array} \right), \left( \begin{array}{c} - b _ {1 2} \\ \vdots \\ - b _ {r 2} \end{array} \right), \dots , \left( \begin{array}{c} - b _ {1, n - r} \\ \vdots \\ - b _ {r, n - r} \end{array} \right),
$$

合起来便得基础解系

$$
\boldsymbol {\xi} _ {1} = \left( \begin{array}{c} - b _ {1 1} \\ \vdots \\ - b _ {r 1} \\ 1 \\ 0 \\ \vdots \\ 0 \end{array} \right), \boldsymbol {\xi} _ {2} = \left( \begin{array}{c} - b _ {1 2} \\ \vdots \\ - b _ {r 2} \\ 0 \\ 1 \\ \vdots \\ 0 \end{array} \right), \dots , \boldsymbol {\xi} _ {n - r} = \left( \begin{array}{c} - b _ {1, n - r} \\ \vdots \\ - b _ {r, n - r} \\ 0 \\ 0 \\ \vdots \\ 1 \end{array} \right).
$$

依据以上的讨论，还可推得

定理7 设  $m \times n$  矩阵  $A$  的秩  $R(A) = r$ ，则  $n$  元齐次线性方程组  $Ax = 0$  的解集  $S$  的秩  $R_{s} = n - r$ .

当  $R(A) = n$  时，方程（1）只有零解，没有基础解系（此时解集  $S$  只含一个零向量）；当  $R(A) = r < n$  时，由定理7可知方程组（1）的基础解系含  $n - r$  个向量.因此，由最大无关组的性质可知，方程组（1）的任何  $n - r$  个线性无关的解都可构成它的基础解系.并由此可知齐次线性方程组的基础解系并不是惟一的，它的通解的形式也不是惟一的.

例12 求齐次线性方程组

$$
\left\{ \begin{array}{l} x _ {1} + x _ {2} - x _ {3} - x _ {4} = 0, \\ 2 x _ {1} - 5 x _ {2} + 3 x _ {3} + 2 x _ {4} = 0, \\ 7 x _ {1} - 7 x _ {2} + 3 x _ {3} + x _ {4} = 0 \end{array} \right.
$$

的基础解系与通解.

解 对系数矩阵  $A$  作初等行变换变为行最简形矩阵，有

$$
A = \left( \begin{array}{c c c c} 1 & 1 & - 1 & - 1 \\ 2 & - 5 & 3 & 2 \\ 7 & - 7 & 3 & 1 \end{array} \right) \xrightarrow [ r _ {3} - 7 r _ {1} ]{r _ {2} - 2 r _ {1}} \left( \begin{array}{c c c c} 1 & 1 & - 1 & - 1 \\ 0 & - 7 & 5 & 4 \\ 0 & - 1 4 & 1 0 & 8 \end{array} \right)
$$

$$
\underbrace {r _ {3} - 2 r _ {2}} \left( \begin{array}{c c c c} 1 & 1 & - 1 & - 1 \\ 0 & - 7 & 5 & 4 \\ 0 & 0 & 0 & 0 \end{array} \right) \xlongequal {r _ {2} \div (- 7)} \left( \begin{array}{c c c c} 1 & 0 & - \frac {2}{7} & - \frac {3}{7} \\ 0 & 1 & - \frac {5}{7} & - \frac {4}{7} \\ 0 & 0 & 0 & 0 \end{array} \right),
$$

便得

$$
\left\{ \begin{array}{l} x _ {1} = \frac {2}{7} x _ {3} + \frac {3}{7} x _ {4}, \\ x _ {2} = \frac {5}{7} x _ {3} + \frac {4}{7} x _ {4}, \end{array} \right. \tag {*}
$$

令  $\binom{x_3}{x_4}=\binom{1}{0}$  及  $\binom{0}{1}$ ，则对应有  $\binom{x_1}{x_2}=\binom{\frac{2}{7}}{\frac{5}{7}}$  及  $\binom{\frac{3}{7}}{\frac{4}{7}}$ ，即得基础解系

$$
\boldsymbol {\xi} _ {1} = \left( \begin{array}{c} \frac {2}{7} \\ \frac {5}{7} \\ 1 \\ 0 \end{array} \right), \quad \boldsymbol {\xi} _ {2} = \left( \begin{array}{c} \frac {3}{7} \\ \frac {4}{7} \\ 0 \\ 1 \end{array} \right),
$$

并由此写出通解

$$
\left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \\ x _ {4} \end{array} \right) = c _ {1} \left( \begin{array}{l} \frac {2}{7} \\ \frac {5}{7} \\ 1 \\ 0 \end{array} \right) + c _ {2} \left( \begin{array}{l} \frac {3}{7} \\ \frac {4}{7} \\ 0 \\ 1 \end{array} \right) \quad (c _ {1}, c _ {2} \in \mathbb {R}).
$$

上一章中线性方程组的解法是从  $(\ast)$  式写出通解（从通解的表达式即可得基础解系），现在从  $(\ast)$  式先取基础解系，再写出通解，两种解法其实没有多少差别.

根据  $(\ast)$  式，如果取  $\binom{x_3}{x_4}=\binom{1}{1}$  及  $\binom{1}{-1}$ ，对应得

$$
\left( \begin{array}{c} {x _ {1}} \\ {x _ {2}} \end{array} \right) = \left( \begin{array}{c} { \frac {5}{7}} \\ { \frac {9}{7}} \end{array} \right)   \text {及}   \left( \begin{array}{c} {- \frac {1}{7}} \\ { \frac {1}{7}} \end{array} \right),
$$

即得不同的基础解系

$$
\boldsymbol {\eta} _ {1} = \left( \begin{array}{c} \frac {5}{7} \\ \frac {9}{7} \\ 1 \\ 1 \end{array} \right), \quad \boldsymbol {\eta} _ {2} = \left( \begin{array}{c} - \frac {1}{7} \\ \frac {1}{7} \\ 1 \\ - 1 \end{array} \right),
$$

从而得通解

$$
\left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \\ x _ {4} \end{array} \right) = k _ {1} \left( \begin{array}{c} \frac {5}{7} \\ \frac {9}{7} \\ 1 \\ 1 \end{array} \right) + k _ {2} \left( \begin{array}{c} - \frac {1}{7} \\ \frac {1}{7} \\ 1 \\ - 1 \end{array} \right) \quad (k _ {1}, k _ {2} \in \mathbb {R}).
$$

显然  $\xi_{1},\xi_{2}$  与  $\pmb{\eta}_{1},\pmb{\eta}_{2}$  是等价的，两个通解虽然形式不一样，但都含两个任意常数，且都可表示方程组的任一解.

上述解法中，由于行最简形矩阵的结构， $x_{1}$  总是选为非自由未知数。对于解方程来说， $x_{1}$  当然也可选为自由未知数。如果要选  $x_{1}$  为自由未知数，那么就不能采用上述化系数矩阵为行最简形矩阵的“标准程序”，而要稍作变化，对系数矩阵  $\mathbf{A}$  作初等行变换时，先把其中某一列（不一定是第一列）化为  $(1,0,0)^{\mathrm{T}}$ 。如本例中第四列数值较简，容易化出两个0：

$$
\boldsymbol {A} = \left( \begin{array}{c c c c} 1 & 1 & - 1 & - 1 \\ 2 & - 5 & 3 & 2 \\ 7 & - 7 & 3 & 1 \end{array} \right) \frac {r _ {2} + 2 r _ {1}}{r _ {3} + r _ {1}} \left( \begin{array}{c c c c} - 1 & - 1 & 1 & 1 \\ 4 & - 3 & 1 & 0 \\ 8 & - 6 & 2 & 0 \end{array} \right) \frac {r _ {3} - 2 r _ {2}}{r _ {1} - r _ {2}} \left( \begin{array}{c c c c} - 5 & 2 & 0 & 1 \\ 4 & - 3 & 1 & 0 \\ 0 & 0 & 0 & 0 \end{array} \right),
$$

上式最后一个矩阵虽不是行最简形矩阵，但也具备行最简形矩阵的功能. 按照这个矩阵，取  $x_{1}, x_{2}$  为自由未知数，便可写出通解

$$
\left\{ \begin{array}{l l} x _ {3} = - 4 x _ {1} + 3 x _ {2}, \\ x _ {4} = 5 x _ {1} - 2 x _ {2} \end{array} \right. \quad (x _ {1}, x _ {2} \text {可 任 意 取 值}),
$$

即

$$
\left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \\ x _ {4} \end{array} \right) = c _ {1} \left( \begin{array}{c} 1 \\ 0 \\ - 4 \\ 5 \end{array} \right) + c _ {2} \left( \begin{array}{c} 0 \\ 1 \\ 3 \\ - 2 \end{array} \right) \quad (c _ {1}, c _ {2} \in \mathbb {R}),
$$

而对应的基础解系为

$$
\left( \begin{array}{c} 1 \\ 0 \\ - 4 \\ 5 \end{array} \right), \left( \begin{array}{c} 0 \\ 1 \\ 3 \\ - 2 \end{array} \right).
$$

定理7不仅是线性方程组各种解法的理论基础，在讨论向量组的线性相关性时也很有用.

例13 设  $A_{m \times n} B_{n \times l} = O$  ，证明  $R(A) + R(B) \leqslant n$ .

证 记  $B = (b_{1}, b_{2}, \dots, b_{l})$ ，则

$$
A \left(\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}, \dots , \boldsymbol {b} _ {l}\right) = (\mathbf {0}, \mathbf {0}, \dots , \mathbf {0}),
$$

即

$$
\boldsymbol {A} \boldsymbol {b} _ {i} = \mathbf {0} (i = 1, 2, \dots , l),
$$

表明矩阵  $\pmb{B}$  的  $l$  个列向量都是齐次方程  $Ax = 0$  的解. 记方程  $Ax = 0$  的解集为  $S$ , 由  $\pmb{b}_i \in S$ , 知有  $R(b_1, b_2, \dots, b_l) \leqslant R_s$ , 即  $R(B) \leqslant R_S$ . 而由定理7有  $R(A) + R_S = n$ , 故  $R(A) + R(B) \leqslant n$ .

例14设  $n$  元齐次线性方程组  $Ax = 0$  与  $Bx = 0$  同解，证明  $R(A) = R(B)$

证 由于方程组  $Ax = 0$  与  $Bx = 0$  有相同的解集，设为  $S$  ，则由定理7即有  $R(A) = n - R_{S}, R(B) = n - R_{S}$  因此  $R(A) = R(B)$

本例的结论表明，当矩阵  $A$  与  $B$  的列数相等时，要证  $R(A) = R(B)$ ，只需证明齐次方程  $Ax = 0$  与  $Bx = 0$  同解.

例15 证明  $R(A^{\mathrm{T}}A) = R(A)$

证 根据例14的结论，往证齐次方程  $Ax = 0$  与  $(A^{\mathrm{T}}A)x = 0$  同解：

若  $x$  满足  $Ax = 0$ ，则有  $A^{\mathrm{T}}(Ax) = 0$ ，即  $(A^{\mathrm{T}}A)x = 0$

若  $x$  满足  $(A^{\mathrm{T}}A)x = 0$  ，则  $x^{\mathrm{T}}(A^{\mathrm{T}}A)x = 0$  ，即  $(Ax)^{\mathrm{T}}(Ax) = 0$  ，从而  $Ax = 0$  （参看第2章例19）.

综上可知方程组  $Ax = 0$  与  $(A^{\mathrm{T}}A)x = 0$  同解，因此  $R(A^{\mathrm{T}}A) = R(A)$

下面讨论非齐次线性方程组.

设有非齐次线性方程组

$$
\left\{ \begin{array}{l} a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n} = b _ {1}, \\ a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n} = b _ {2}, \\ \dots \dots \dots \dots \\ a _ {m 1} x _ {1} + a _ {m 2} x _ {2} + \dots + a _ {m n} x _ {n} = b _ {m}, \end{array} \right. \tag {4}
$$

它也可写作向量方程

$$
A x = b, \tag {5}
$$

向量方程（5）的解也就是方程组（4）的解向量，它具有

性质3设  $x = \eta_{1}$  及  $x = \eta_{2}$  都是向量方程（5）的解，则  $x = \eta_{1} - \eta_{2}$  为对应的齐次线性方程组

$$
A x = 0 \tag {6}
$$

的解.

证  $A(\eta_1 - \eta_2) = A\eta_1 - A\eta_2 = b - b = 0,$

即  $x = \eta_{1} - \eta_{2}$  满足方程（6）.

证毕

性质4设  $x = \eta$  是方程（5）的解，  $x = \xi$  是方程（6）的解，则  $x = \xi +\eta$  仍是方程

（5）的解.

证  $A(\xi +\eta) = A\xi +A\eta = 0 + b = b,$

即  $x = \xi +\eta$  满足方程（5）.

于是，如果求得方程（5）的一个解  $\pmb{\eta}^{*}$  （称为特解），那么方程（5）的通解为

$x = k_{1}\xi_{1} + \dots +k_{n - r}\xi_{n - r} + \eta^{*}(k_{1},\dots ,k_{n - r}$  为任意实数），

其中  $\xi_{1},\dots ,\xi_{n - r}$  是方程（6）的基础解系

事实上，由性质4知上式右端向量总是方程（5）的解；反过来，设  $x^0$  为方程（5）的任一解.由性质3知  $x^{0} - \eta^{*}$  是方程（6）的解，从而可由其基础解系线性表示为

$$
\boldsymbol {x} ^ {0} - \boldsymbol {\eta} ^ {*} = k _ {1} ^ {0} \boldsymbol {\xi} _ {1} + k _ {2} ^ {0} \boldsymbol {\xi} _ {2} + \dots + k _ {n - r} ^ {0} \boldsymbol {\xi} _ {n - r},
$$

即

$$
\boldsymbol {x} ^ {0} = \boldsymbol {\eta} ^ {*} + k _ {1} ^ {0} \boldsymbol {\xi} _ {1} + k _ {2} ^ {0} \boldsymbol {\xi} _ {2} + \dots + k _ {n - r} ^ {0} \boldsymbol {\xi} _ {n - r}.
$$

至此我们已得到了非齐次线性方程的解的结构：

非齐次方程的通解  $=$  对应的齐次方程的通解  $+$  非齐次方程的一个特解

例16 求解方程组

$$
\left\{ \begin{array}{l} x _ {1} - x _ {2} - x _ {3} + x _ {4} = 0, \\ x _ {1} - x _ {2} + x _ {3} - 3 x _ {4} = 1, \\ x _ {1} - x _ {2} - 2 x _ {3} + 3 x _ {4} = - \frac {1}{2}. \end{array} \right.
$$

解 对增广矩阵  $\pmb{B}$  施行初等行变换：

$$
\begin{array}{l} \boldsymbol {B} = \left( \begin{array}{r r r r r} 1 & - 1 & - 1 & 1 & 0 \\ 1 & - 1 & 1 & - 3 & 1 \\ 1 & - 1 & - 2 & 3 & - \frac {1}{2} \end{array} \right) \xrightarrow [ r _ {3} - r _ {1} ]{r _ {2} - r _ {1}} \left( \begin{array}{r r r r r} 1 & - 1 & - 1 & 1 & 0 \\ 0 & 0 & 2 & - 4 & 1 \\ 0 & 0 & - 1 & 2 & - \frac {1}{2} \end{array} \right) \\ \overbrace {\frac {r _ {1} - r _ {3}}{r _ {2} \div 2} \left( \begin{array}{c c c c c} 1 & - 1 & 0 & - 1 & \frac {1}{2} \\ 0 & 0 & 1 & - 2 & \frac {1}{2} \\ 0 & 0 & 0 & 0 & 0 \end{array} \right)} ^ {r _ {1} - r _ {3}}, \\ \end{array}
$$

可见  $R(A) = R(B) = 2$  ，故方程组有解，并有

$$
\left\{ \begin{array}{l} x _ {1} = x _ {2} + x _ {4} + \frac {1}{2}, \\ x _ {3} = 2 x _ {4} + \frac {1}{2}. \end{array} \right.
$$

取  $x_{2} = x_{4} = 0$  ，则  $x_{1} = x_{3} = \frac{1}{2}$  即得方程组的一个解

$$
\boldsymbol {\eta} ^ {*} = \left( \begin{array}{c} \frac {1}{2} \\ 0 \\ \frac {1}{2} \\ 0 \end{array} \right),
$$

在对应的齐次线性方程组  $\left\{ \begin{array}{l}x_{1} = x_{2} + x_{4},\\ x_{3} = 2x_{4} \end{array} \right.$  中，取

$$
\binom {x _ {2}} {x _ {4}} = \binom {1} {0}   \text {及} \binom {0} {1}  , \text {则} \binom {x _ {1}} {x _ {3}} = \binom {1} {0}   \text {及} \binom {1} {2}  ,
$$

即得对应的齐次线性方程组的基础解系

$$
\boldsymbol {\xi} _ {1} = \left( \begin{array}{l} 1 \\ 1 \\ 0 \\ 0 \end{array} \right), \boldsymbol {\xi} _ {2} = \left( \begin{array}{l} 1 \\ 0 \\ 2 \\ 1 \end{array} \right),
$$

于是所求通解为

$$
\left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \\ x _ {4} \end{array} \right) = c _ {1} \left( \begin{array}{l} 1 \\ 1 \\ 0 \\ 0 \end{array} \right) + c _ {2} \left( \begin{array}{l} 1 \\ 0 \\ 2 \\ 1 \end{array} \right) + \left( \begin{array}{l} \frac {1}{2} \\ 0 \\ \frac {1}{2} \\ 0 \end{array} \right) \quad (c _ {1}, c _ {2} \in \mathbb {R}).
$$

# §5 向量空间

本章§1中把n维向量的全体所构成的集合Rⁿ叫做n维向量空间.下面介绍向量空间的有关知识.

定义6 设  $V$  为  $n$  维向量的集合，如果集合  $V$  非空，且集合  $V$  对于向量的加法及数乘两种运算封闭，那么就称集合  $V$  为向量空间。

所谓封闭，是指在集合  $V$  中可以进行向量的加法及数乘两种运算。具体地说，就是：若  $a \in V, b \in V$ ，则  $a + b \in V$ ；若  $a \in V, \lambda \in \mathbb{R}$ ，则  $\lambda a \in V$ 。

例173维向量的全体  $\mathbb{R}^3$  是一个向量空间.因为任意两个3维向量之和仍然是3维向量，数  $\lambda$  乘3维向量也仍然是3维向量，它们都属于  $\mathbb{R}^3$  .我们可以用

有向线段形象地表示3维向量，从而向量空间  $\mathbb{R}^3$  可形象地看作以坐标原点为起点的有向线段的全体。由于以原点为起点的有向线段与其终点一一对应，因此  $\mathbb{R}^3$  也可看作取定坐标原点的点空间。

类似地， $n$  维向量的全体  $\mathbb{R}^n$  也是一个向量空间. 不过当  $n > 3$  时，它没有直观的几何意义.

例18 集合

$$
V = \left\{\boldsymbol {x} = \left(0, x _ {2}, \dots , x _ {n}\right) ^ {\mathrm {T}} \mid x _ {2}, \dots , x _ {n} \in \mathbb {R} \right\}
$$

是一个向量空间. 因为若  $\pmb{a} = (0, a_2, \dots, a_n)^{\mathrm{T}} \in V, \pmb{b} = (0, b_2, \dots, b_n)^{\mathrm{T}} \in V, \lambda \in \mathbb{R}$ , 则

$$
\begin{array}{l} \boldsymbol {a} + \boldsymbol {b} = (0, a _ {2} + b _ {2}, \dots , a _ {n} + b _ {n}) ^ {\mathrm {T}} \in V, \\ \lambda a = (0, \lambda a _ {2}, \dots , \lambda a _ {n}) ^ {\mathrm {T}} \in V. \\ \end{array}
$$

例19 集合

$$
V = \left\{x = \left(1, x _ {2}, \dots , x _ {n}\right) ^ {\mathrm {T}} \mid x _ {2}, \dots , x _ {n} \in \mathbb {R} \right\}
$$

不是向量空间，因为若  $a = (1, a_2, \dots, a_n)^{\mathrm{T}} \in V$  ，则

$$
2 a = (2, 2 a _ {2}, \dots , 2 a _ {n}) ^ {\mathrm {T}} \notin V.
$$

例20  $n$  元齐次线性方程组的解集

$$
S = \left\{x \mid A x = 0 \right\}
$$

是一个向量空间（称为齐次线性方程组的解空间）. 因为由齐次线性方程组的解的性质1和性质2，即知其解集  $S$  对向量的线性运算封闭

例21 非齐次线性方程组的解集

$$
S = \{x \mid A x = b \}
$$

不是向量空间. 因为当  $S$  为空集时,  $S$  不是向量空间; 当  $S$  非空时, 若  $\pmb{\eta} \in S$ , 则  $A(2\pmb{\eta}) = 2b \neq b$ , 故  $2\pmb{\eta} \notin S$ .

例22 设  $a, b$  为两个已知的  $n$  维向量，集合

$$
L = \{x = \lambda a + \mu b | \lambda , \mu \in \mathbb {R} \}
$$

是一个向量空间. 因为若  $x_{1} = \lambda_{1}a + \mu_{1}b, x_{2} = \lambda_{2}a + \mu_{2}b, k \in \mathbb{R}$ , 则有

$$
\boldsymbol {x} _ {1} + \boldsymbol {x} _ {2} = (\lambda_ {1} + \lambda_ {2}) \boldsymbol {a} + (\mu_ {1} + \mu_ {2}) \boldsymbol {b} \in L,
$$

$$
k \boldsymbol {x} _ {1} = (k \lambda_ {1}) \boldsymbol {a} + (k \mu_ {1}) \boldsymbol {b} \in L.
$$

这个向量空间称为由向量  $a, b$  所生成的向量空间

一般地，由向量组  $a_1, a_2, \dots, a_m$  所生成的向量空间为

$$
L = \left\{x = \lambda_ {1} a _ {1} + \lambda_ {2} a _ {2} + \dots + \lambda_ {m} a _ {m} \mid \lambda_ {1}, \lambda_ {2}, \dots , \lambda_ {m} \in \mathbb {R} \right\}.
$$

例23 设向量组  $a_1, \dots, a_m$  与向量组  $b_1, \dots, b_s$  等价，记

$$
L _ {1} = \left\{x = \lambda_ {1} a _ {1} + \dots + \lambda_ {m} a _ {m} \mid \lambda_ {1}, \dots , \lambda_ {m} \in \mathbb {R} \right\},
$$

$$
L _ {2} = \left\{x = \mu_ {1} b _ {1} + \dots + \mu_ {s} b _ {s} \mid \mu_ {1}, \dots , \mu_ {s} \in \mathbb {R} \right\},
$$

试证  $L_{1} = L_{2}$

证 设  $x \in L_{1}$ , 则  $x$  可由  $a_{1}, \cdots, a_{m}$  线性表示. 因  $a_{1}, \cdots, a_{m}$  可由  $b_{1}, \cdots, b_{s}$  线性表示, 故  $x$  可由  $b_{1}, \cdots, b_{s}$  线性表示, 所以  $x \in L_{2}$ . 这就是说, 若  $x \in L_{1}$ , 则  $x \in L_{2}$ , 因此  $L_{1} \subseteq L_{2}$ .

类似地可证：若  $x \in L_2$ ，则  $x \in L_1$ ，因此  $L_2 \subseteq L_1$

因为  $L_{1} \subseteq L_{2}, L_{2} \subseteq L_{1}$ , 所以  $L_{1} = L_{2}$ .

定义7 设有向量空间  $V_{1}$  及  $V_{2}$ , 若  $V_{1} \subseteq V_{2}$ , 就称  $V_{1}$  是  $V_{2}$  的子空间.

例如任何由  $n$  维向量所组成的向量空间  $V$ , 总有  $V \subseteq \mathbb{R}^{n}$ , 这样的向量空间总是  $\mathbb{R}^{n}$  的子空间. 据此可知, 例18、例20、例22中的向量空间均是  $\mathbb{R}^{n}$  的子空间.

定义8 设  $V$  为向量空间，如果  $r$  个向量  $a_1, a_2, \dots, a_r \in V$  ，且满足

（i）  $a_1, a_2, \dots, a_r$  线性无关；

（ii）  $V$  中任一向量都可由  $a_1, a_2, \dots, a_r$  线性表示，

那么，向量组  $a_1, a_2, \dots, a_r$  就称为向量空间  $V$  的一个基， $r$  称为向量空间  $V$  的维数，并称  $V$  为  $r$  维向量空间。

如果向量空间  $V$  没有基，那么  $V$  的维数为0.0维向量空间只含一个零向量0.

若把向量空间  $V$  看作向量组，则由最大无关组的等价定义可知， $V$  的基就是向量组的最大无关组， $V$  的维数就是向量组的秩。

例如，由例8知，任何  $n$  个线性无关的  $n$  维向量都可以是向量空间  $\mathbb{R}^n$  的一个基，且由此可知  $\mathbb{R}^n$  的维数为  $n$  ，所以我们把  $\mathbb{R}^n$  称为  $n$  维向量空间

又如，向量空间

$$
V = \left\{x = \left(0, x _ {2}, \dots , x _ {n}\right) ^ {\mathrm {T}} \mid x _ {2}, \dots , x _ {n} \in \mathbb {R} \right\}
$$

的一个基可取为  $e_2 = (0,1,0,\dots ,0)^{\mathrm{T}},\dots ,e_n = (0,\dots ,0,1)^{\mathrm{T}}$  ，并由此可知它是  $n - 1$  维向量空间.

设由向量组  $a_1, a_2, \dots, a_m$  所生成的向量空间

$$
L = \left\{x = \lambda_ {1} a _ {1} + \lambda_ {2} a _ {2} + \dots + \lambda_ {m} a _ {m} \mid \lambda_ {1}, \lambda_ {2}, \dots , \lambda_ {m} \in \mathbb {R} \right\},
$$

显然向量空间  $L$  与向量组  $a_1, a_2, \dots, a_m$  等价，所以向量组  $a_1, a_2, \dots, a_m$  的最大无关组就是  $L$  的一个基，向量组  $a_1, a_2, \dots, a_m$  的秩就是  $L$  的维数。

若向量组  $a_1, a_2, \dots, a_r$  是向量空间  $V$  的一个基，则  $V$  可表示为

$$
V = \left\{x = \lambda_ {1} a _ {1} + \dots + \lambda_ {r} a _ {r} \mid \lambda_ {1}, \dots , \lambda_ {r} \in \mathbb {R} \right\},
$$

即  $V$  是基所生成的向量空间，这就较清楚地显示出向量空间  $V$  的构造

例如齐次线性方程组的解空间  $S = \{x\mid Ax = 0\}$  ，若能找到解空间的一个基 $\xi_1,\xi_2,\dots ,\xi_{n - r}$  ，则解空间可表示为

$$
S = \left\{x = c _ {1} \xi_ {1} + c _ {2} \xi_ {2} + \dots + c _ {n - r} \xi_ {n - r} \mid c _ {1}, c _ {2}, \dots , c _ {n - r} \in \mathbb {R} \right\}.
$$

定义9 如果在向量空间  $V$  中取定一个基  $a_1, a_2, \dots, a_r$ , 那么  $V$  中任一向量  $x$  可惟一地表示为

$$
\boldsymbol {x} = \lambda_ {1} \boldsymbol {a} _ {1} + \lambda_ {2} \boldsymbol {a} _ {2} + \dots + \lambda_ {r} \boldsymbol {a} _ {r},
$$

数组  $\lambda_1, \lambda_2, \dots, \lambda_r$  称为向量  $x$  在基  $a_1, a_2, \dots, a_r$  中的坐标.

特别地，在  $n$  维向量空间  $\mathbb{R}^n$  中取单位坐标向量组  $e_1, e_2, \dots, e_n$  为基，则以  $x_1, x_2, \dots, x_n$  为分量的向量  $\pmb{x}$ ，可表示为

$$
\boldsymbol {x} = x _ {1} \boldsymbol {e} _ {1} + x _ {2} \boldsymbol {e} _ {2} + \dots + x _ {n} \boldsymbol {e} _ {n},
$$

可见向量在基  $e_1, e_2, \dots, e_n$  中的坐标就是该向量的分量. 因此， $e_1, e_2, \dots, e_n$  叫做  $\mathbb{R}^n$  中的自然基

例24 设

$$
\boldsymbol {A} = \left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \boldsymbol {a} _ {3}\right) = \left( \begin{array}{r r r} 2 & 2 & - 1 \\ 2 & - 1 & 2 \\ - 1 & 2 & 2 \end{array} \right), \boldsymbol {B} = \left(\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}\right) = \left( \begin{array}{r r} 1 & 4 \\ 0 & 3 \\ - 4 & 2 \end{array} \right).
$$

验证  $a_1, a_2, a_3$  是  $\mathbb{R}^3$  的一个基，并求  $b_1, b_2$  在这个基中的坐标

解 要证  $a_1, a_2, a_3$  是  $\mathbb{R}^3$  的一个基，只要证  $a_1, a_2, a_3$  线性无关，即只要证  $A \sim E$ .

设  $b_{1} = x_{11}a_{1} + x_{21}a_{2} + x_{31}a_{3}, b_{2} = x_{12}a_{1} + x_{22}a_{2} + x_{32}a_{3}$  即

$$
\left(\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}\right) = \left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \boldsymbol {a} _ {3}\right) \left( \begin{array}{l l} x _ {1 1} & x _ {1 2} \\ x _ {2 1} & x _ {2 2} \\ x _ {3 1} & x _ {3 2} \end{array} \right),
$$

记作  $B = AX$

对矩阵  $(A, B)$  施行初等行变换，若  $A$  能变为  $E$ ，则  $a_1, a_2, a_3$  为  $\mathbb{R}^3$  的一个基，且当  $A$  变为  $E$  时， $B$  变为  $X = A^{-1}B$ .

$$
\begin{array}{l} (A, B) = \left( \begin{array}{c c c c c} 2 & 2 & - 1 & 1 & 4 \\ 2 & - 1 & 2 & 0 & 3 \\ - 1 & 2 & 2 & - 4 & 2 \end{array} \right) \frac {1}{\overbrace {r _ {2} - 2 r _ {1}}} \left( \begin{array}{c c c c c} 1 & 1 & 1 & - 1 & 3 \\ 0 & - 3 & 0 & 2 & - 3 \\ 0 & 3 & 3 & - 5 & 5 \end{array} \right) \\ \underbrace {r _ {2} \div (- 3)} _ {r _ {3} \div 3} \left( \begin{array}{c c c c c} 1 & 1 & 1 & - 1 & 3 \\ 0 & 1 & 0 & - \frac {2}{3} & 1 \\ 0 & 1 & 1 & - \frac {5}{3} & \frac {5}{3} \end{array} \right) \underbrace {r _ {1} - r _ {3}} _ {r _ {3} - r _ {2}} \left( \begin{array}{c c c c c} 1 & 0 & 0 & \frac {2}{3} & \frac {4}{3} \\ 0 & 1 & 0 & - \frac {2}{3} & 1 \\ 0 & 0 & 1 & - 1 & \frac {2}{3} \end{array} \right). \\ \end{array}
$$

因有  $A\sim E$  ，故  $a_1,a_2,a_3$  为  $\mathbb{R}^3$  的一个基，且

$$
\left(\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}\right) = \left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \boldsymbol {a} _ {3}\right) \left( \begin{array}{l l} \frac {2}{3} & \frac {4}{3} \\ - \frac {2}{3} & 1 \\ - 1 & \frac {2}{3} \end{array} \right),
$$

即  $b_{1}, b_{2}$  在基  $a_{1}, a_{2}, a_{3}$  中的坐标依次为

$$
\frac {2}{3}, - \frac {2}{3}, - 1 \quad \text {和} \quad \frac {4}{3}, 1, \frac {2}{3}.
$$

例25 在  $\mathbb{R}^3$  中取定一个基  $a_1, a_2, a_3$ ，再取一个新基  $b_1, b_2, b_3$ ，设  $A = (a_1, a_2, a_3)$ ， $B = (b_1, b_2, b_3)$ 。求用  $a_1, a_2, a_3$  表示  $b_1, b_2, b_3$  的表示式（基变换公式），并求向量在两个基中的坐标之间的关系式（坐标变换公式）。

解因

$$
(a _ {1}, a _ {2}, a _ {3}) = (e _ {1}, e _ {2}, e _ {3}) A, \quad (e _ {1}, e _ {2}, e _ {3}) = (a _ {1}, a _ {2}, a _ {3}) A ^ {- 1}.
$$

故

$$
\left(\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}, \boldsymbol {b} _ {3}\right) = \left(\boldsymbol {e} _ {1}, \boldsymbol {e} _ {2}, \boldsymbol {e} _ {3}\right) \boldsymbol {B} = \left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \boldsymbol {a} _ {3}\right) \boldsymbol {A} ^ {- 1} \boldsymbol {B},
$$

即基变换公式为

$$
\left(\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}, \boldsymbol {b} _ {3}\right) = \left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \boldsymbol {a} _ {3}\right) P,
$$

其中表示式的系数矩阵  $P = A^{-1}B$  称为从旧基到新基的过渡矩阵

设向量  $\pmb{x}$  在旧基和新基中的坐标分别为  $y_{1}, y_{2}, y_{3}$  和  $z_{1}, z_{2}, z_{3}$ ，即

$$
\boldsymbol {x} = \left(\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \boldsymbol {a} _ {3}\right) \left( \begin{array}{l} y _ {1} \\ y _ {2} \\ y _ {3} \end{array} \right), \quad \boldsymbol {x} = \left(\boldsymbol {b} _ {1}, \boldsymbol {b} _ {2}, \boldsymbol {b} _ {3}\right) \left( \begin{array}{l} z _ {1} \\ z _ {2} \\ z _ {3} \end{array} \right),
$$

故  $A\left( \begin{array}{l}y_{1}\\ y_{2}\\ y_{3} \end{array} \right) = B\left( \begin{array}{l}z_{1}\\ z_{2}\\ z_{3} \end{array} \right)$  ，得  $\left( \begin{array}{l}z_{1}\\ z_{2}\\ z_{3} \end{array} \right) = B^{-1}A\left( \begin{array}{l}y_{1}\\ y_{2}\\ y_{3} \end{array} \right)$  即

$$
\left( \begin{array}{l} z _ {1} \\ z _ {2} \\ z _ {3} \end{array} \right) = P ^ {- 1} \left( \begin{array}{l} y _ {1} \\ y _ {2} \\ y _ {3} \end{array} \right),
$$

这就是从旧坐标到新坐标的坐标变换公式

例26 设  $\mathbb{R}^3$  的两个基I和Ⅱ为

$$
I: a _ {1} = \left( \begin{array}{l} 1 \\ 0 \\ 0 \end{array} \right), a _ {2} = \left( \begin{array}{l} 1 \\ 1 \\ 0 \end{array} \right), a _ {3} = \left( \begin{array}{l} 1 \\ 1 \\ 1 \end{array} \right); \quad I I: b _ {1} = \left( \begin{array}{l} 1 \\ 2 \\ 1 \end{array} \right), b _ {2} = \left( \begin{array}{l} 2 \\ 3 \\ 3 \end{array} \right), b _ {3} = \left( \begin{array}{l} 3 \\ 7 \\ 1 \end{array} \right),
$$

（1）求由基I到基Ⅱ的过渡矩阵；

（2）设向量  $c$  在基I中的坐标为-2,1,2，求  $c$  在基Ⅱ中的坐标

解（1）由基I到基Ⅱ的过渡矩阵  $P = A^{-1}B$  ，其中  $A = (a_{1},a_{2},a_{3}),B = (b_{1},$ $\pmb {b}_2,\pmb {b}_3)$  .用矩阵的初等行变换把矩阵  $(A,B)$  中的  $\mathbf{A}$  变成  $\pmb{E}$  ，则  $\pmb{B}$  相应地变成 $\pmb{A}^{-1}\pmb{B}$

$$
\begin{array}{l} (A, B) = \left(a _ {1}, a _ {2}, a _ {3}, b _ {1}, b _ {2}, b _ {3}\right) = \left( \begin{array}{l l l l l l} 1 & 1 & 1 & 1 & 2 & 3 \\ 0 & 1 & 1 & 2 & 3 & 7 \\ 0 & 0 & 1 & 1 & 3 & 1 \end{array} \right) \\ \underset {r} {\sim} \left( \begin{array}{c c c c c c} 1 & 0 & 0 & - 1 & - 1 & - 4 \\ 0 & 1 & 0 & 1 & 0 & 6 \\ 0 & 0 & 1 & 1 & 3 & 1 \end{array} \right). \\ \end{array}
$$

于是，过渡矩阵  $P = \begin{pmatrix} -1 & -1 & -4\\ 1 & 0 & 6\\ 1 & 3 & 1 \end{pmatrix} .$

（2）易求得  $P^{-1} = \begin{pmatrix} -18 & -11 & -6\\ 5 & 3 & 2\\ 3 & 2 & 1 \end{pmatrix}$  故向量  $\pmb{c}$  在基Ⅱ中的坐标（向量）为

$$
P ^ {- 1} \left( \begin{array}{c} - 2 \\ 1 \\ 2 \end{array} \right) = \left( \begin{array}{c c c} - 1 8 & - 1 1 & - 6 \\ 5 & 3 & 2 \\ 3 & 2 & 1 \end{array} \right) \left( \begin{array}{c} - 2 \\ 1 \\ 2 \end{array} \right) = \left( \begin{array}{c} 1 3 \\ - 3 \\ - 2 \end{array} \right),
$$

即向量  $c$  在基Ⅱ中的坐标为13，-3，-2.

# 习题四

1. 已知向量组

$$
A: a _ {1} = \left( \begin{array}{l} 0 \\ 1 \\ 2 \\ 3 \end{array} \right), a _ {2} = \left( \begin{array}{l} 3 \\ 0 \\ 1 \\ 2 \end{array} \right), a _ {3} = \left( \begin{array}{l} 2 \\ 3 \\ 0 \\ 1 \end{array} \right); \quad B: b _ {1} = \left( \begin{array}{l} 2 \\ 1 \\ 1 \\ 2 \end{array} \right), b _ {2} = \left( \begin{array}{l} 0 \\ - 2 \\ 1 \\ 1 \end{array} \right), b _ {3} = \left( \begin{array}{l} 4 \\ 4 \\ 1 \\ 3 \end{array} \right),
$$

证明向量组  $B$  能由向量组  $A$  线性表示，但向量组  $A$  不能由向量组  $B$  线性表示

2. 已知向量组

$$
A: a _ {1} = \left( \begin{array}{l} 0 \\ 1 \\ 1 \end{array} \right), a _ {2} = \left( \begin{array}{l} 1 \\ 1 \\ 0 \end{array} \right); \quad B: b _ {1} = \left( \begin{array}{l} - 1 \\ 0 \\ 1 \end{array} \right), b _ {2} = \left( \begin{array}{l} 1 \\ 2 \\ 1 \end{array} \right), b _ {3} = \left( \begin{array}{l} 3 \\ 2 \\ - 1 \end{array} \right),
$$

证明向量组  $A$  与向量组  $B$  等价

3. 判定下列向量组是线性相关还是线性无关：

（1）  $\left( \begin{array}{l} - 1\\ 3\\ 1 \end{array} \right),\left( \begin{array}{l}2\\ 1\\ 0 \end{array} \right),\left( \begin{array}{l}1\\ 4\\ 1 \end{array} \right);$

(2)  $\left( \begin{array}{l} 2 \\ 3 \\ 0 \end{array} \right), \left( \begin{array}{l} -1 \\ 4 \\ 0 \end{array} \right), \left( \begin{array}{l} 0 \\ 0 \\ 2 \end{array} \right)$ .

4. 问  $a$  取什么值时下列向量组线性相关？

$$
\boldsymbol {a} _ {1} = \left( \begin{array}{l} a \\ 1 \\ 1 \end{array} \right), \boldsymbol {a} _ {2} = \left( \begin{array}{c} 1 \\ a \\ - 1 \end{array} \right), \boldsymbol {a} _ {3} = \left( \begin{array}{l} 1 \\ - 1 \\ a \end{array} \right).
$$

5. 设矩阵  $A = aa^{\mathrm{T}} + bb^{\mathrm{T}}$  ，这里  $\mathbf{a},\mathbf{b}$  为  $n$  维列向量.证明：

(1)  $R(A) \leqslant 2$ ;

（2）当  $a, b$  线性相关时， $R(A) \leqslant 1$ .

6. 设  $a_1, a_2$  线性无关， $a_1 + b, a_2 + b$  线性相关，求向量  $\pmb{b}$  用  $a_1, a_2$  线性表示的表示式

7. 设  $a_1, a_2$  线性相关， $b_1, b_2$  也线性相关，问  $a_1 + b_1, a_2 + b_2$  是否一定线性相关？试举例说明之.

8. 举例说明下列各命题是错误的：

（1）若向量组  $a_1, a_2, \dots, a_m$  是线性相关的，则  $a_1$  可由  $a_2, \dots, a_m$  线性表示；

（2）若有不全为0的数  $\lambda_1, \lambda_2, \dots, \lambda_m$ ，使

$$
\lambda_ {1} a _ {1} + \dots + \lambda_ {m} a _ {m} + \lambda_ {1} b _ {1} + \dots + \lambda_ {m} b _ {m} = 0
$$

成立，则  $a_1, \dots, a_m$  线性相关， $b_1, \dots, b_m$  亦线性相关；

（3）若只有当  $\lambda_1,\dots ,\lambda_m$  全为0时，等式

$$
\lambda_ {1} a _ {1} + \dots + \lambda_ {m} a _ {m} + \lambda_ {1} b _ {1} + \dots + \lambda_ {m} b _ {m} = 0
$$

才能成立，则  $a_1, \dots, a_m$  线性无关， $b_1, \dots, b_m$  亦线性无关；

（4）若  $a_1,\dots ,a_m$  线性相关，  $\pmb {b}_1,\dots ,\pmb {b}_m$  亦线性相关，则有不全为0的数  $\lambda_{1},\dots ,\lambda_{m}$  ，使

$$
\lambda_ {1} a _ {1} + \dots + \lambda_ {m} a _ {m} = 0, \lambda_ {1} b _ {1} + \dots + \lambda_ {m} b _ {m} = 0
$$

同时成立.

9. 设  $b_{1} = a_{1} + a_{2}, b_{2} = a_{2} + a_{3}, b_{3} = a_{3} + a_{4}, b_{4} = a_{4} + a_{1}$ ，证明向量组  $b_{1}, b_{2}, b_{3}, b_{4}$  线性相关.

10. 设  $b_{1} = a_{1}, b_{2} = a_{1} + a_{2}, \dots, b_{r} = a_{1} + a_{2} + \dots + a_{r}$ ，且向量组  $a_{1}, a_{2}, \dots, a_{r}$  线性无关，证明向量组  $b_{1}, b_{2}, \dots, b_{r}$  线性无关.

11. 设向量组  $a_{1}, a_{2}, a_{3}$  线性无关，判断向量组  $b_{1}, b_{2}, b_{3}$  的线性相关性：

(1)  $b_{1} = a_{1} + a_{2}, b_{2} = 2a_{2} + 3a_{3}, b_{3} = 5a_{1} + 3a_{2}$ ;

(2)  $b_{1} = a_{1} + 2a_{2} + 3a_{3}, b_{2} = 2a_{1} + 2a_{2} + 4a_{3}, b_{3} = 3a_{1} + a_{2} + 3a_{3}$ ;

(3)  $b_{1} = a_{1} - a_{2}, b_{2} = 2a_{2} + a_{3}, b_{3} = a_{1} + a_{2} + a_{3}$ .

12. 设向量组  $B: b_{1}, \cdots, b_{r}$  能由向量组  $A: a_{1}, \cdots, a_{s}$  线性表示为

$$
\left(\boldsymbol {b} _ {1}, \dots , \boldsymbol {b} _ {r}\right) = \left(\boldsymbol {a} _ {1}, \dots , \boldsymbol {a} _ {s}\right) K,
$$

其中  $\pmb{K}$  为  $s\times r$  矩阵，且向量组  $A$  线性无关.证明向量组  $B$  线性无关的充分必要条件是矩阵  $\pmb{K}$  的秩  $R(K) = r$

13. 求下列向量组的秩，并求一个最大无关组：

(1)  $\mathbf{a}_1 = \begin{pmatrix} 1 \\ 2 \\ -1 \\ 4 \end{pmatrix}, \mathbf{a}_2 = \begin{pmatrix} 9 \\ 100 \\ 10 \\ 4 \end{pmatrix}, \mathbf{a}_3 = \begin{pmatrix} -2 \\ -4 \\ 2 \\ -8 \end{pmatrix}$ ;

(2)  $\mathbf{a}_1 = \begin{pmatrix} 1 \\ 2 \\ 1 \\ 3 \end{pmatrix}, \mathbf{a}_2 = \begin{pmatrix} 4 \\ -1 \\ -5 \\ -6 \end{pmatrix}, \mathbf{a}_3 = \begin{pmatrix} 1 \\ -3 \\ -4 \\ -7 \end{pmatrix}.$

14. 利用初等行变换求下列矩阵的列向量组的一个最大无关组，并把其余列向量用最大无关组线性表示：

(1)  $\begin{pmatrix} 25 & 31 & 17 & 43 \\ 75 & 94 & 53 & 132 \\ 75 & 94 & 54 & 134 \\ 25 & 32 & 20 & 48 \end{pmatrix}$ ;

(2)  $\left( \begin{array}{ccccc}1 & 1 & 2 & 2 & 1\\ 0 & 2 & 1 & 5 & -1\\ 2 & 0 & 3 & -1 & 3\\ 1 & 1 & 0 & 4 & -1 \end{array} \right).$

15. 设向量组

$$
\left( \begin{array}{l} a \\ 3 \\ 1 \end{array} \right), \left( \begin{array}{l} 2 \\ b \\ 3 \end{array} \right), \left( \begin{array}{l} 1 \\ 2 \\ 1 \end{array} \right), \left( \begin{array}{l} 2 \\ 3 \\ 1 \end{array} \right)
$$

的秩为2，求  $a,b$

16. 设向量组  $A: a_1, a_2$ ；向量组  $B: a_1, a_2, a_3$ ；向量组  $C: a_1, a_2, a_4$  的秩为  $R_A = R_B = 2, R_C = 3$ ，求向量组  $D: a_1, a_2, 2a_3 - 3a_4$  的秩.

17. 设有  $n$  维向量组  $A: a_1, a_2, \dots, a_n$ ，证明它们线性无关的充分必要条件是：任一  $n$  维向量都可由它们线性表示。

18. 设向量组  $a_1, a_2, \dots, a_m$  线性相关，且  $a_1 \neq 0$  ，证明存在某个向量  $a_k (2 \leqslant k \leqslant m)$  ，使  $a_k$  能由  $a_1, \dots, a_{k-1}$  线性表示

19.设  $\begin{array}{l}\left\{\begin{array}{ll}\pmb{\beta}_{1}=\alpha_{2}+\alpha_{3}+\cdots+\alpha_{n},\\ \pmb{\beta}_{2}=\alpha_{1}+\alpha_{3}+\cdots+\alpha_{n},\\ \cdots\cdots\cdots\cdots\\ \pmb{\beta}_{n}=\alpha_{1}+\alpha_{2}+\cdots+\alpha_{n-1},\end{array}\right. \end{array}$

证明向量组  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  与向量组  $\beta_{1},\beta_{2},\dots ,\beta_{n}$  等价

20. 已知 3 阶矩阵  $A$  与 3 维列向量  $x$  满足  $A^3 x = 3Ax - A^2 x$ ，且向量组  $x, Ax, A^2 x$  线性无关.

（1）记  $y = Ax,z = Ay,P = (x,y,z)$  ，求3阶矩阵  $\pmb{B}$  ，使  $AP = PB$  ；（2）求  $|A|$

21. 求下列齐次线性方程组的基础解系：

(1)  $\left\{ \begin{array}{l} x_{1} - 8x_{2} + 10x_{3} + 2x_{4} = 0, \\ 2x_{1} + 4x_{2} + 5x_{3} - x_{4} = 0, \\ 3x_{1} + 8x_{2} + 6x_{3} - 2x_{4} = 0; \end{array} \right.$

(2)  $\left\{ \begin{array}{l} 2x_{1} - 3x_{2} - 2x_{3} + x_{4} = 0, \\ 3x_{1} + 5x_{2} + 4x_{3} - 2x_{4} = 0, \\ 8x_{1} + 7x_{2} + 6x_{3} - 3x_{4} = 0; \end{array} \right.$

(3)  $n x_{1} + (n - 1) x_{2} + \dots - 2 x_{n - 1} + x_{n} = 0$ .

22. 设  $A = \begin{pmatrix} 2 & -2 & 1 & 3 \\ 9 & -5 & 2 & 8 \end{pmatrix}$ , 求一个  $4 \times 2$  矩阵  $B$ , 使  $AB = O$ , 且  $R(B) = 2$ .

23. 求一个齐次线性方程组，使它的基础解系为

$$
\boldsymbol {\xi} _ {1} = (0, 1, 2, 3) ^ {\mathrm {T}}, \boldsymbol {\xi} _ {2} = (3, 2, 1, 0) ^ {\mathrm {T}}.
$$

24. 设四元齐次线性方程组

$$
I: \left\{ \begin{array}{l} x _ {1} + x _ {2} = 0, \\ x _ {2} - x _ {4} = 0; \end{array} \right.
$$

$$
\mathrm {I I}: \left\{ \begin{array}{l} x _ {1} - x _ {2} + x _ {3} = 0, \\ x _ {2} - x _ {3} + x _ {4} = 0, \end{array} \right.
$$

求：（1）方程组I与Ⅱ的基础解系；（2）I与Ⅱ的公共解

25. 设  $n$  阶矩阵  $\mathbf{A}$  满足  $A^2 = A, E$  为  $n$  阶单位矩阵，证明

$$
R (A) + R (A - E) = n.
$$

提示：利用矩阵秩的性质  $⑥$  和  $⑧$

26. 设  $A$  为  $n$  阶矩阵  $(n \geqslant 2)$ ,  $A^{*}$  为  $A$  的伴随矩阵, 证明

$$
R (A ^ {*}) = \left\{ \begin{array}{l l} n, & \text {当} R (A) = n, \\ 1, & \text {当} R (A) = n - 1, \\ 0, & \text {当} R (A) \leqslant n - 2. \end{array} \right.
$$

27. 求下列非齐次线性方程组的一个解及对应的齐次线性方程组的基础解系：

(1)  $\left\{ \begin{array}{l} x_{1} + x_{2} = 5, \\ 2x_{1} + x_{2} + x_{3} + 2x_{4} = 1, \\ 5x_{1} + 3x_{2} + 2x_{3} + 2x_{4} = 3; \end{array} \right.$

(2)  $\left\{ \begin{array}{l} x_{1} - 5x_{2} + 2x_{3} - 3x_{4} = 11, \\ 5x_{1} + 3x_{2} + 6x_{3} - x_{4} = -1, \\ 2x_{1} + 4x_{2} + 2x_{3} + x_{4} = -6. \end{array} \right.$

28. 设四元非齐次线性方程组的系数矩阵的秩为3，已知  $\pmb{\eta}_{1},\pmb{\eta}_{2},\pmb{\eta}_{3}$  是它的三个解向量，且

$$
\boldsymbol {\eta} _ {1} = \left( \begin{array}{l} 2 \\ 3 \\ 4 \\ 5 \end{array} \right), \boldsymbol {\eta} _ {2} + \boldsymbol {\eta} _ {3} = \left( \begin{array}{l} 1 \\ 2 \\ 3 \\ 4 \end{array} \right),
$$

求该方程组的通解.

29. 设有向量组  $A: a_1 = \begin{pmatrix} \alpha \\ 2 \\ 10 \end{pmatrix}, a_2 = \begin{pmatrix} -2 \\ 1 \\ 5 \end{pmatrix}, a_3 = \begin{pmatrix} -1 \\ 1 \\ 4 \end{pmatrix}$  及向量  $b = \begin{pmatrix} 1 \\ \beta \\ -1 \end{pmatrix}$ ，问  $\alpha, \beta$  为何值时：

（1）向量  $\pmb{b}$  不能由向量组  $A$  线性表示；

（2）向量  $\pmb{b}$  能由向量组  $A$  线性表示，且表示式惟一；

（3）向量  $\pmb{b}$  能由向量组  $A$  线性表示，且表示式不惟一，并求一般表示式

30. 设

$$
\boldsymbol {a} = \left( \begin{array}{l} a _ {1} \\ a _ {2} \\ a _ {3} \end{array} \right), \boldsymbol {b} = \left( \begin{array}{l} b _ {1} \\ b _ {2} \\ b _ {3} \end{array} \right), \boldsymbol {c} = \left( \begin{array}{l} c _ {1} \\ c _ {2} \\ c _ {3} \end{array} \right) (a _ {i} ^ {2} + b _ {i} ^ {2} \neq 0, i = 1, 2, 3),
$$

证明三直线  $\left\{ \begin{array}{l} l_{1}: a_{1}x + b_{1}y + c_{1} = 0, \\ l_{2}: a_{2}x + b_{2}y + c_{2} = 0, \\ l_{3}: a_{3}x + b_{3}y + c_{3} = 0 \end{array} \right.$  相交于一点的充分必要条件为：向量组  $a, b$  线性无关，且向量组  $a, b, c$  线性相关.

31. 设矩阵  $A = (a_{1}, a_{2}, a_{3}, a_{4})$ ，其中  $a_{2}, a_{3}, a_{4}$  线性无关， $a_{1} = 2a_{2} - a_{3}$ ，向量  $b = a_{1} + a_{2} + a_{3} + a_{4}$ ，求方程  $Ax = b$  的通解。

32. 设  $\pmb{\eta}^{*}$  是非齐次线性方程组  $Ax = b$  的一个解， $\xi_{1}, \dots, \xi_{n-r}$  是对应的齐次线性方程组的一个基础解系。证明：

（1） $\eta^{*}, \xi_{1}, \dots, \xi_{n-r}$  线性无关；

(2)  $\eta^{*}, \eta^{*} + \xi_{1}, \dots, \eta^{*} + \xi_{n - r}$  线性无关.

33. 设  $\eta_1, \dots, \eta_s$  是非齐次线性方程组  $Ax = b$  的  $s$  个解， $k_1, \dots, k_s$  为实数，满足  $k_1 + k_2 + \dots + k_s = 1$ 。证明

$$
\boldsymbol {x} = k _ {1} \boldsymbol {\eta} _ {1} + k _ {2} \boldsymbol {\eta} _ {2} + \dots + k _ {x} \boldsymbol {\eta} _ {x}
$$

也是它的解.

34. 设非齐次线性方程组  $Ax = b$  的系数矩阵的秩为  $r, \eta_1, \dots, \eta_{n-r+1}$  是它的  $n-r+1$  个线性无关的解（由题32知它确有  $n-r+1$  个线性无关的解）。试证它的任一解可表示为

$x = k_{1}\eta_{1} + \dots +k_{n - r + 1}\eta_{n - r + 1}$  （其中  $k_{1} + \dots +k_{n - r + 1} = 1)$

35. 设

$V_{1} = \{x = (x_{1},x_{2},\dots ,x_{n})^{T}|x_{1},\dots ,x_{n}\in \mathbb{R}$  满足  $x_{1} + \dots +x_{n} = 0\}$

$V_{2} = \{x = (x_{1},x_{2},\dots ,x_{n})^{\mathrm{T}}|x_{1},\dots ,x_{n}\in \mathbb{R}$  满足  $x_{1} + \dots +x_{n} = 1\}$

问  $V_{1}, V_{2}$  是不是向量空间？为什么？

36. 由  $a_1 = (1,1,0,0)^{\mathrm{T}}, a_2 = (1,0,1,1)^{\mathrm{T}}$  所生成的向量空间记作  $L_1$ , 由  $b_1 = (2,-1,3,3)^{\mathrm{T}}, b_2 = (0,1,-1,-1)^{\mathrm{T}}$  所生成的向量空间记作  $L_2$ , 试证  $L_1 = L_2$ .

37. 验证  $a_1 = (1, -1, 0)^{\mathrm{T}}, a_2 = (2, 1, 3)^{\mathrm{T}}, a_3 = (3, 1, 2)^{\mathrm{T}}$  为  $\mathbb{R}^3$  的一个基，并把  $\pmb{v}_1 = (5, 0, 7)^{\mathrm{T}}, \pmb{v}_2 = (-9, -8, -13)^{\mathrm{T}}$  用这个基线性表示.

38. 已知  $\mathbb{R}^3$  的两个基为

$$
\pmb {a} _ {1} = \left( \begin{array}{c} {1} \\ {1} \\ {1} \end{array} \right), \pmb {a} _ {2} = \left( \begin{array}{c} {1} \\ {0} \\ {- 1} \end{array} \right), \pmb {a} _ {3} = \left( \begin{array}{c} {1} \\ {0} \\ {1} \end{array} \right) \quad \text {及} \quad \pmb {b} _ {1} = \left( \begin{array}{c} {1} \\ {2} \\ {1} \end{array} \right), \pmb {b} _ {2} = \left( \begin{array}{c} {2} \\ {3} \\ {4} \end{array} \right), \pmb {b} _ {3} = \left( \begin{array}{c} {3} \\ {4} \\ {3} \end{array} \right),
$$

（1）求由基  $a_1, a_2, a_3$  到基  $b_1, b_2, b_3$  的过渡矩阵  $P$ ；

（2）设向量  $\pmb{x}$  在前一基中的坐标为  $(1,1,3)^{\mathrm{T}}$  ，求它在后一基中的坐标

# 第5章 相似矩阵及二次型

本章主要讨论方阵的特征值与特征向量、方阵的相似对角化和二次型的化简等问题，其中涉及向量的内积、长度及正交等知识，下面先介绍这些知识.

# §1 向量的内积、长度及正交性

定义1 设有  $n$  维向量

$$
\boldsymbol {x} = \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right), \quad \boldsymbol {y} = \left( \begin{array}{c} y _ {1} \\ y _ {2} \\ \vdots \\ y _ {n} \end{array} \right),
$$

令

$$
[ x, y ] = x _ {1} y _ {1} + x _ {2} y _ {2} + \dots + x _ {n} y _ {n},
$$

$[x, y]$  称为向量  $x$  与  $y$  的内积.

内积是两个向量之间的一种运算，其结果是一个实数，用矩阵记号表示，当  $x$  与  $y$  都是列向量时，有

$$
[ x, y ] = x ^ {T} y.
$$

内积具有下列性质（其中  $x, y, z$  为  $n$  维向量， $\lambda$  为实数）：

（i）  $[x,y] = [y,x]$

（ii）  $[\lambda x,y] = \lambda [x,y]$

（iii）  $[x + y,z] = [x,z] + [y,z]$

（iv）当  $x = 0$  时，  $[x,x] = 0$  ；当  $x\neq 0$  时，  $[x,x] > 0$

这些性质可根据内积定义直接证明，请读者给出相关证明.利用这些性质，还可证明施瓦茨(Schwarz)不等式(这里不证）

$$
[ x, y ] ^ {2} \leqslant [ x, x ] [ y, y ].
$$

在解析几何中，我们曾引进向量的数量积

$$
x \cdot y = | x | | y | \cos \theta ,
$$

且在直角坐标系中，有数量积的计算公式

$$
\left(x _ {1}, x _ {2}, x _ {3}\right) \cdot \left(y _ {1}, y _ {2}, y _ {3}\right) = x _ {1} y _ {1} + x _ {2} y _ {2} + x _ {3} y _ {3},
$$

$n$  维向量的内积是数量积的一种推广，但  $n$  维向量没有3维向量那样直观的长度和夹角的概念，因此只能按数量积的直角坐标计算公式来推广.并且反过来，

利用内积来定义  $n$  维向量的长度和夹角：

定义2 令

$$
\| \boldsymbol {x} \| = \sqrt {\left[ \boldsymbol {x} , \boldsymbol {x} \right]} = \sqrt {x _ {1} ^ {2} + x _ {2} ^ {2} + \cdots + x _ {n} ^ {2}},
$$

$\| x\|$  称为  $n$  维向量  $\pmb{x}$  的长度（或范数）.

向量的长度具有下述性质：

（i）非负性 当  $x \neq 0$  时， $\| x \| > 0$ ；当  $x = 0$  时， $\| x \| = 0$ ；

（ii）齐次性  $\| \lambda x\| = |\lambda |\| x\|$

可见这里所定义的向量长度具有解析几何中向量长度的基本属性.

当  $\| x\| = 1$  时，称  $x$  为单位向量.若  $a\neq 0$  ，取  $x = \frac{a}{\parallel a\parallel}$  则  $x$  是一个单位向量.由向量  $\pmb{a}$  得到  $\pmb{x}$  的过程称为把向量  $\pmb{a}$  单位化

由施瓦茨不等式，有

$$
- 1 \leqslant \frac {[ x , y ]}{\| x \| \| y \|} \leqslant 1 (\text {当} \| x \| \| y \| \neq 0 \text {时}),
$$

于是有下面的定义：

当  $x \neq 0, y \neq 0$  时，

$$
\theta = \arccos  \frac {[ x , y ]}{\| x \| \| y \|}
$$

称为  $n$  维向量  $\pmb{x}$  与  $\pmb{y}$  的夹角.

当  $[x, y] = 0$  时，称向量  $x$  与  $y$  正交。显然，若  $x = 0$ ，则  $x$  与任何向量都正交。

下面讨论正交向量组的性质.所谓正交向量组，是指一组两两正交的非零向量.

定理1 若  $n$  维向量  $a_1, a_2, \dots, a_r$  是一组两两正交的非零向量，则  $a_1, a_2, \dots, a_r$  线性无关.

证 设有  $\lambda_1, \lambda_2, \dots, \lambda_r$  使

$$
\lambda_ {1} \boldsymbol {a} _ {1} + \lambda_ {2} \boldsymbol {a} _ {2} + \dots + \lambda_ {r} \boldsymbol {a} _ {r} = 0,
$$

以  $a_1$  与上式两端作内积，因当  $i \geqslant 2$  时， $[a_1, a_i] = 0$ ，故得

$$
\lambda_ {1} [ a _ {1}, a _ {1} ] = 0,
$$

因  $a_1 \neq 0$ ，故  $[a_1, a_1] = \|a_1\|^2 \neq 0$ ，从而必有  $\lambda_1 = 0$ 。类似可证  $\lambda_2 = 0, \dots, \lambda_r = 0$ 。于是向量组  $a_1, a_2, \dots, a_r$  线性无关。证毕

例1 已知3维向量空间  $\mathbb{R}^3$  中两个向量

$$
\boldsymbol {a} _ {1} = \left( \begin{array}{l} 1 \\ 1 \\ 1 \end{array} \right), \boldsymbol {a} _ {2} = \left( \begin{array}{l} 1 \\ - 2 \\ 1 \end{array} \right)
$$

正交，试求一个非零向量  $a_3$  ，使  $a_1, a_2, a_3$  两两正交

解记

$$
\boldsymbol {A} = \left( \begin{array}{l} \boldsymbol {a} _ {1} ^ {\mathrm {T}} \\ \boldsymbol {a} _ {2} ^ {\mathrm {T}} \end{array} \right) = \left( \begin{array}{c c c} 1 & 1 & 1 \\ 1 & - 2 & 1 \end{array} \right),
$$

$a_{3}$  应满足齐次线性方程  $Ax = 0$  ，即

$$
\left( \begin{array}{c c c} 1 & 1 & 1 \\ 1 & - 2 & 1 \end{array} \right) \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ x _ {3} \end{array} \right) = \left( \begin{array}{c} 0 \\ 0 \end{array} \right),
$$

由

$$
A \sim \left( \begin{array}{c c c} 1 & 1 & 1 \\ 0 & - 3 & 0 \end{array} \right) \sim \left( \begin{array}{c c c} 1 & 0 & 1 \\ 0 & 1 & 0 \end{array} \right),
$$

得  $\left\{ \begin{array}{l}x_{1} = -x_{3}\\ x_{2} = 0 \end{array} \right.$  ，从而有基础解系  $\left( \begin{array}{c} - 1\\ 0\\ 1 \end{array} \right)$  取  $a_3 = \left( \begin{array}{c} - 1\\ 0\\ 1 \end{array} \right)$  即合所求.

定义3设  $n$  维向量  $\pmb{e}_1,\pmb{e}_2,\dots ,\pmb{e}_r$  是向量空间  $V(V\subseteq \mathbb{R}^n)$  的一个基，如果 $e_1,\dots ,e_r$  两两正交，且都是单位向量，则称  $e_1,\dots ,e_r$  是  $V$  的一个标准正交基例如

$$
\boldsymbol {e} _ {1} = \left( \begin{array}{c} \frac {1}{\sqrt {2}} \\ \frac {1}{\sqrt {2}} \\ 0 \\ 0 \end{array} \right),
$$

$$
\boldsymbol {e} _ {2} = \left( \begin{array}{c} \frac {1}{\sqrt {2}} \\ - \frac {1}{\sqrt {2}} \\ 0 \\ 0 \end{array} \right),
$$

$$
\boldsymbol {e} _ {3} = \left( \begin{array}{c} 0 \\ 0 \\ \frac {1}{\sqrt {2}} \\ \frac {1}{\sqrt {2}} \end{array} \right),
$$

$$
\boldsymbol {e} _ {4} = \left( \begin{array}{c} 0 \\ 0 \\ \frac {1}{\sqrt {2}} \\ - \frac {1}{\sqrt {2}} \end{array} \right)
$$

就是  $\mathbb{R}^4$  的一个标准正交基

若  $e_1, \dots, e_r$  是  $V$  的一个标准正交基，那么  $V$  中任一向量  $\pmb{a}$  应能由  $e_1, \dots, e_r$  线性表示，设表示式为

$$
\boldsymbol {a} = \lambda_ {1} \boldsymbol {e} _ {1} + \lambda_ {2} \boldsymbol {e} _ {2} + \dots + \lambda_ {r} \boldsymbol {e} _ {r},
$$

为求其中的系数  $\lambda_{i}(i = 1,\dots ,r)$  ，可用  $e_i^{\mathrm{T}}$  左乘上式，有

$$
\boldsymbol {e} _ {i} ^ {\mathrm {T}} \boldsymbol {a} = \lambda_ {i} \boldsymbol {e} _ {i} ^ {\mathrm {T}} \boldsymbol {e} _ {i} = \lambda_ {i},
$$

即

$$
\lambda_ {i} = e _ {i} ^ {\mathrm {T}} a = [ a, e _ {i} ],
$$

这就是向量在标准正交基中的坐标的计算公式. 利用这个公式能方便地求得向量的坐标, 因此, 我们在给向量空间取基时常常取标准正交基

设  $a_1, \dots, a_r$  是向量空间  $V$  的一个基，要求  $V$  的一个标准正交基。这也就是要找一组两两正交的单位向量  $e_1, \dots, e_r$ ，使  $e_1, \dots, e_r$  与  $a_1, \dots, a_r$  等价。这样一个问题，称为把基  $a_1, \dots, a_r$  标准正交化。

我们可以用以下办法把  $a_1, \dots, a_r$  标准正交化：取

$$
\boldsymbol {b} _ {1} = \boldsymbol {a} _ {1},
$$

$$
\boldsymbol {b} _ {2} = \boldsymbol {a} _ {2} - \frac {[ \boldsymbol {b} _ {1} , \boldsymbol {a} _ {2} ]}{[ \boldsymbol {b} _ {1} , \boldsymbol {b} _ {1} ]} \boldsymbol {b} _ {1},
$$

$$
\dots
$$

$$
\boldsymbol {b} _ {r} = \boldsymbol {a} _ {r} - \frac {\left[ \boldsymbol {b} _ {1} , \boldsymbol {a} _ {r} \right]}{\left[ \boldsymbol {b} _ {1} , \boldsymbol {b} _ {1} \right]} \boldsymbol {b} _ {1} - \frac {\left[ \boldsymbol {b} _ {2} , \boldsymbol {a} _ {r} \right]}{\left[ \boldsymbol {b} _ {2} , \boldsymbol {b} _ {2} \right]} \boldsymbol {b} _ {2} - \dots - \frac {\left[ \boldsymbol {b} _ {r - 1} , \boldsymbol {a} _ {r} \right]}{\left[ \boldsymbol {b} _ {r - 1} , \boldsymbol {b} _ {r - 1} \right]} \boldsymbol {b} _ {r - 1},
$$

容易验证  $b_{1},\dots ,b_{r}$  两两正交，且  $b_{1},\dots ,b_{r}$  与  $a_1,\dots ,a_r$  等价

然后把它们单位化，即取

$$
e _ {1} = \frac {1}{\| b _ {1} \|} b _ {1}, e _ {2} = \frac {1}{\| b _ {2} \|} b _ {2}, \dots , e _ {r} = \frac {1}{\| b _ {r} \|} b _ {r},
$$

就是  $V$  的一个标准正交基

上述从线性无关向量组  $a_1, \dots, a_r$  导出正交向量组  $b_1, \dots, b_r$  的过程称为施密特(Schmidt)正交化. 它不仅满足  $b_1, \dots, b_r$  与  $a_1, \dots, a_r$  等价，还满足：对任何  $k (1 \leqslant k \leqslant r)$ ，向量组  $b_1, \dots, b_k$  与  $a_1, \dots, a_k$  等价.

例2设  $a_1 = \begin{pmatrix} 1 \\ 2 \\ -1 \end{pmatrix}, a_2 = \begin{pmatrix} -1 \\ 3 \\ 1 \end{pmatrix}, a_3 = \begin{pmatrix} 4 \\ -1 \\ 0 \end{pmatrix}$  ，试用施密特正交化把这组向量标准正交化.

解取

$$
\boldsymbol {b} _ {1} = \boldsymbol {a} _ {1},
$$

$$
\boldsymbol {b} _ {2} = \boldsymbol {a} _ {2} - \frac {\left[ \boldsymbol {a} _ {2} , \boldsymbol {b} _ {1} \right]}{\| \boldsymbol {b} _ {1} \| ^ {2}} \boldsymbol {b} _ {1} = \binom {- 1} {3} - \frac {4}{6} \binom {1} {2} = \frac {5}{3} \binom {- 1} {1},
$$

$$
\begin{array}{l} \boldsymbol {b} _ {3} = \boldsymbol {a} _ {3} - \frac {\left[ \boldsymbol {a} _ {3} , \boldsymbol {b} _ {1} \right]}{\| \boldsymbol {b} _ {1} \| ^ {2}} \boldsymbol {b} _ {1} - \frac {\left[ \boldsymbol {a} _ {3} , \boldsymbol {b} _ {2} \right]}{\| \boldsymbol {b} _ {2} \| ^ {2}} \boldsymbol {b} _ {2} \\ = \binom {4} {- 1} - \frac {1}{3} \binom {1} {2} + \frac {5}{3} \binom {- 1} {1} = 2 \binom {1} {0}. \\ \end{array}
$$

再把它们单位化，取

$$
\boldsymbol {e} _ {1} = \frac {\boldsymbol {b} _ {1}}{\| \boldsymbol {b} _ {1} \|} = \frac {1}{\sqrt {6}} \left( \begin{array}{l} 1 \\ 2 \\ - 1 \end{array} \right), \boldsymbol {e} _ {2} = \frac {\boldsymbol {b} _ {2}}{\| \boldsymbol {b} _ {2} \|} = \frac {1}{\sqrt {3}} \left( \begin{array}{l} - 1 \\ 1 \\ 1 \end{array} \right), \boldsymbol {e} _ {3} = \frac {\boldsymbol {b} _ {3}}{\| \boldsymbol {b} _ {3} \|} = \frac {1}{\sqrt {2}} \left( \begin{array}{l} 1 \\ 0 \\ 1 \end{array} \right),
$$

$e_1, e_2, e_3$  即合所求.

本例中各向量如图5.1所示. 用解析几何的术语解释如下：

$b_{2} = a_{2} - c_{2}$  ，而  $c_{2}$  为  $a_{2}$  在  $\pmb{b}_{1}$  上的投影向量，即

$$
\boldsymbol {c} _ {2} = \left[ \boldsymbol {a} _ {2}, \frac {\boldsymbol {b} _ {1}}{\| \boldsymbol {b} _ {1} \|} \right] \frac {\boldsymbol {b} _ {1}}{\| \boldsymbol {b} _ {1} \|} = \frac {[ \boldsymbol {a} _ {2} , \boldsymbol {b} _ {1} ]}{\| \boldsymbol {b} _ {1} \| ^ {2}} \boldsymbol {b} _ {1}.
$$

$b_{3} = a_{3} - c_{3}$  ，而  $c_{3}$  为  $a_{3}$  在平行于  $b_{1}, b_{2}$  的平面上的投影向量，由于  $b_{1} \perp b_{2}$ ，故  $c_{3}$  等于  $a_{3}$  分别在  $b_{1}, b_{2}$  上的投影向量  $c_{31}$  及  $c_{32}$  之和，即

$$
\boldsymbol {c} _ {3} = \boldsymbol {c} _ {3 1} + \boldsymbol {c} _ {3 2} = \frac {\left[ \boldsymbol {a} _ {3} , \boldsymbol {b} _ {1} \right]}{\| \boldsymbol {b} _ {1} \| ^ {2}} \boldsymbol {b} _ {1} + \frac {\left[ \boldsymbol {a} _ {3} , \boldsymbol {b} _ {2} \right]}{\| \boldsymbol {b} _ {2} \| ^ {2}} \boldsymbol {b} _ {2}.
$$

![](file:///Users/jance/MinerU/线性代数（第六版） (同济大学数学系) (z-library.sk, 1lib.sk, z-lib.sk).pdf-9a8cf768-e6c4-404e-a7ec-592023abdf92/images/a473216f2da38ce20c3ee550f884579ac801f5c1d90617f5912e3dff26a63fbf.jpg)



图5.1


例3已知  $a_1 = \begin{pmatrix} 1 \\ 1 \\ 1 \end{pmatrix}$  求一组非零向量  $a_2, a_3$ ，使  $a_1, a_2, a_3$  两两正交

解  $a_2, a_3$  应满足方程  $a_1^{\mathrm{T}}x = 0$ ，即

$$
x _ {1} + x _ {2} + x _ {3} = 0,
$$

它的基础解系为

$$
\boldsymbol {\xi} _ {1} = \left( \begin{array}{c} - 1 \\ 1 \\ 0 \end{array} \right), \boldsymbol {\xi} _ {2} = \left( \begin{array}{c} - 1 \\ 0 \\ 1 \end{array} \right),
$$

把基础解系正交化，亦即取

$$
\boldsymbol {a} _ {2} = \boldsymbol {\xi} _ {1} = \left( \begin{array}{c} - 1 \\ 1 \\ 0 \end{array} \right),
$$

$$
\boldsymbol {a} _ {3} = \boldsymbol {\xi} _ {2} - \frac {[ \boldsymbol {\xi} _ {1} , \boldsymbol {\xi} _ {2} ]}{[ \boldsymbol {\xi} _ {1} , \boldsymbol {\xi} _ {1} ]} \boldsymbol {\xi} _ {1} = \left( \begin{array}{c} - 1 \\ 0 \\ 1 \end{array} \right) - \frac {1}{2} \left( \begin{array}{c} - 1 \\ 1 \\ 0 \end{array} \right) = \frac {1}{2} \left( \begin{array}{c} - 1 \\ - 1 \\ 2 \end{array} \right),
$$

因  $a_2, a_3$  是  $\xi_1, \xi_2$  的线性组合，故它们仍与  $a_1$  正交，于是  $a_2, a_3$  即合所求.

定义4 如果  $n$  阶矩阵  $\mathbf{A}$  满足

$A^{\mathrm{T}}A = E$  （即  $A^{-1} = A^{\mathrm{T}}$  ）

那么称  $A$  为正交矩阵，简称正交阵

上式用  $A$  的列向量表示，即是

$$
\left( \begin{array}{c} \boldsymbol {a} _ {1} ^ {\mathrm {T}} \\ \boldsymbol {a} _ {2} ^ {\mathrm {T}} \\ \vdots \\ \boldsymbol {a} _ {n} ^ {\mathrm {T}} \end{array} \right) (\boldsymbol {a} _ {1}, \boldsymbol {a} _ {2}, \dots , \boldsymbol {a} _ {n}) = E,
$$

这也就是  $n^2$  个关系式

$$
\pmb {a} _ {i} ^ {\mathrm {T}} \pmb {a} _ {j} = \left\{ \begin{array}{l l} 1, \text {当} i = j, \\ 0, \text {当} i \neq j \end{array} \right. (i, j = 1, 2, \dots , n),
$$

这就说明：方阵  $A$  为正交矩阵的充分必要条件是  $A$  的列向量都是单位向量，且两两正交.

因为  $A^{\mathrm{T}}A = E$  与  $AA^{\mathrm{T}} = E$  等价，所以上述结论对  $\pmb{A}$  的行向量亦成立.

由此可见， $n$  阶正交矩阵  $\mathbf{A}$  的  $n$  个列（行）向量构成向量空间  $\mathbb{R}^n$  的一个标准正交基.

例4 验证矩阵

$$
P = \left( \begin{array}{c c c c} \frac {1}{2} & - \frac {1}{2} & \frac {1}{2} & - \frac {1}{2} \\ \frac {1}{2} & - \frac {1}{2} & - \frac {1}{2} & \frac {1}{2} \\ \frac {1}{\sqrt {2}} & \frac {1}{\sqrt {2}} & 0 & 0 \\ 0 & 0 & \frac {1}{\sqrt {2}} & \frac {1}{\sqrt {2}} \end{array} \right)
$$

是正交矩阵.

证  $P$  的每个列向量都是单位向量，且两两正交，所以  $P$  是正交矩阵

正交矩阵有下述性质：

（i）若  $\mathbf{A}$  为正交矩阵，则  $A^{-1} = A^{\mathrm{T}}$  也是正交矩阵，且  $|\mathbf{A}| = 1$  或  $(-1)$

（ii）若  $A$  和  $B$  都是正交矩阵，则  $AB$  也是正交矩阵

这些性质都可根据正交矩阵的定义直接证得，请读者证明之

定义5 若  $P$  为正交矩阵，则线性变换  $y = Px$  称为正交变换

设  $y = Px$  为正交变换，则有

$$
\| y \| = \sqrt {y ^ {\mathrm {T}} y} = \sqrt {x ^ {\mathrm {T}} P ^ {\mathrm {T}} P x} = \sqrt {x ^ {\mathrm {T}} x} = \| x \|.
$$

由于  $\| x\|$  表示向量的长度，相当于线段的长度，因此  $\| y\| = \| x\|$  说明经正交变换线段长度保持不变（从而三角形的形状保持不变），这是正交变换的优良特性.

# §2 方阵的特征值与特征向量

工程技术中的一些问题，如振动问题和稳定性问题，常可归结为求一个方阵的特征值和特征向量的问题。数学中诸如方阵的对角化及解微分方程组等问题，也都要用到特征值的理论。

定义6 设  $A$  是  $n$  阶矩阵，如果数  $\lambda$  和  $n$  维非零列向量  $\pmb{x}$  使关系式

$$
A x = \lambda x \tag {1}
$$

成立，那么，这样的数  $\lambda$  称为矩阵  $A$  的特征值，非零向量  $\pmb{x}$  称为  $A$  的对应于特征值  $\lambda$  的特征向量.

（1）式也可写成

$$
(A - \lambda E) x = 0,
$$

这是  $n$  个未知数  $n$  个方程的齐次线性方程组，它有非零解的充分必要条件是系数行列式

$$
\left| A - \lambda E \right| = 0,
$$

即

$$
\left| \begin{array}{c c c c} a _ {1 1} - \lambda & a _ {1 2} & \dots & a _ {1 n} \\ a _ {2 1} & a _ {2 2} - \lambda & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} - \lambda \end{array} \right| = 0.
$$

上式是以  $\lambda$  为未知数的一元  $n$  次方程，称为矩阵  $\mathbf{A}$  的特征方程，其左端 $|A - \lambda E|$  是  $\lambda$  的  $n$  次多项式，记作  $f(\lambda)$ ，称为矩阵  $\mathbf{A}$  的特征多项式。显然， $\mathbf{A}$  的特征值就是特征方程的解。特征方程在复数范围内恒有解，其个数为方程的次数（重根按重数计算），因此， $n$  阶矩阵  $\mathbf{A}$  在复数范围内有  $n$  个特征值。

设  $n$  阶矩阵  $A = (a_{ij})$  的特征值为  $\lambda_1, \lambda_2, \dots, \lambda_n$ ，不难证明①

（i）  $\lambda_1 + \lambda_2 + \dots +\lambda_n = a_{11} + a_{22} + \dots +a_{nn};$

(ii)  $\lambda_1\lambda_2\dots \lambda_n = |A|$

由(ii)可知  $A$  是可逆矩阵的充分必要条件是它的  $n$  个特征值全不为零

设  $\lambda = \lambda_{i}$  为矩阵  $A$  的一个特征值，则由方程

$$
(A - \lambda_ {i} E) x = 0
$$

可求得非零解  $x = p_{i}$  ，那么  $\pmb{p_i}$  便是  $\pmb{A}$  的对应于特征值  $\lambda_{i}$  的特征向量.（若  $\lambda_{i}$  为实数，则  $\pmb{p_i}$  可取实向量；若  $\lambda_{i}$  为复数，则  $\pmb{p_i}$  为复向量.）

例5 求矩阵  $A = \begin{pmatrix} 3 & -1 \\ -1 & 3 \end{pmatrix}$  的特征值和特征向量.

解  $A$  的特征多项式为

$$
| A - \lambda E | = \left| \begin{array}{c c} 3 - \lambda & - 1 \\ - 1 & 3 - \lambda \end{array} \right| = (3 - \lambda) ^ {2} - 1 = 8 - 6 \lambda + \lambda^ {2} = (4 - \lambda) (2 - \lambda),
$$

所以  $A$  的特征值为  $\lambda_1 = 2, \lambda_2 = 4$ .

当  $\lambda_{1} = 2$  时，对应的特征向量应满足

$$
\left( \begin{array}{c c} 3 - 2 & - 1 \\ - 1 & 3 - 2 \end{array} \right) \left( \begin{array}{c} x _ {1} \\ x _ {2} \end{array} \right) = \left( \begin{array}{c} 0 \\ 0 \end{array} \right),
$$

即

$$
\left( \begin{array}{c c} 1 & - 1 \\ - 1 & 1 \end{array} \right) \left( \begin{array}{c} x _ {1} \\ x _ {2} \end{array} \right) = \left( \begin{array}{c} 0 \\ 0 \end{array} \right),
$$

解得  $x_{1} = x_{2}$  ，所以对应的特征向量可取为

$$
p _ {1} = \left( \begin{array}{c} 1 \\ 1 \end{array} \right).
$$

当  $\lambda_{2} = 4$  时，由

$$
\binom {3 - 4} {- 1} \binom {x _ {1}} {x _ {2}} = \binom {0} {0},
$$

即

$$
\left( \begin{array}{l l} - 1 & - 1 \\ - 1 & - 1 \end{array} \right) \left( \begin{array}{l} x _ {1} \\ x _ {2} \end{array} \right) = \left( \begin{array}{l} 0 \\ 0 \end{array} \right),
$$

解得  $x_{1} = -x_{2}$  ，所以对应的特征向量可取为

$$
\boldsymbol {p} _ {2} = \left( \begin{array}{c} - 1 \\ 1 \end{array} \right).
$$

显然，若  $p_i$  是矩阵  $\mathbf{A}$  的对应于特征值  $\lambda_{i}$  的特征向量，则  $k p_{i}$  （  $k\neq 0$  ）也是对应于  $\lambda_{i}$  的特征向量.

例6 求矩阵

$$
\boldsymbol {A} = \left( \begin{array}{c c c} - 1 & 1 & 0 \\ - 4 & 3 & 0 \\ 1 & 0 & 2 \end{array} \right)
$$

的特征值和特征向量.

解  $A$  的特征多项式为

$$
| A - \lambda E | = \left| \begin{array}{c c c} - 1 - \lambda & 1 & 0 \\ - 4 & 3 - \lambda & 0 \\ 1 & 0 & 2 - \lambda \end{array} \right| = (2 - \lambda) (1 - \lambda) ^ {2},
$$

所以  $A$  的特征值为  $\lambda_1 = 2, \lambda_2 = \lambda_3 = 1$ .

当  $\lambda_{1} = 2$  时，解方程  $(A - 2E)x = 0$  由

$$
\boldsymbol {A} - 2 \boldsymbol {E} = \left( \begin{array}{c c c} - 3 & 1 & 0 \\ - 4 & 1 & 0 \\ 1 & 0 & 0 \end{array} \right) \sim \left( \begin{array}{c c c} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 0 \end{array} \right),
$$

得基础解系

$$
\boldsymbol {p} _ {1} = \left( \begin{array}{l} 0 \\ 0 \\ 1 \end{array} \right),
$$

所以  $k p_{1}(k \neq 0)$  是对应于  $\lambda_{1} = 2$  的全部特征向量

当  $\lambda_{2} = \lambda_{3} = 1$  时，解方程  $(A - E)x = 0$  由

$$
\boldsymbol {A} - \boldsymbol {E} = \left( \begin{array}{c c c} - 2 & 1 & 0 \\ - 4 & 2 & 0 \\ 1 & 0 & 1 \end{array} \right) \sim \left( \begin{array}{c c c} 1 & 0 & 1 \\ 0 & 1 & 2 \\ 0 & 0 & 0 \end{array} \right),
$$

得基础解系

$$
\boldsymbol {p} _ {2} = \left( \begin{array}{c} - 1 \\ - 2 \\ 1 \end{array} \right),
$$

所以  $kp_{2}(k\neq 0)$  是对应于  $\lambda_2 = \lambda_3 = 1$  的全部特征向量

例7设  $\lambda$  是方阵  $A$  的特征值，证明

（1） $\lambda^2$  是  $A^2$  的特征值；

（2）当  $A$  可逆时，  $\frac{1}{\lambda}$  是  $A^{-1}$  的特征值

证 因  $\lambda$  是  $A$  的特征值, 故有  $p \neq 0$  使  $Ap = \lambda p$ . 于是

（1）因为  $A^2 p = A(Ap) = A(\lambda p) = \lambda (Ap) = \lambda^2 p$  ，所以  $\lambda^2$  是  $A^2$  的特征值

（2）当  $A$  可逆时，由  $Ap = \lambda p$  ，有  $p = \lambda A^{-1}p$  ，因  $p\neq 0$  ，知  $\lambda \neq 0$  ，故

$$
A ^ {- 1} p = \frac {1}{\lambda} p,
$$

所以  $\frac{1}{\lambda}$  是  $A^{-1}$  的特征值.

按此例类推，不难证明：若  $\lambda$  是  $A$  的特征值，则  $\lambda^k$  是  $A^k$  的特征值； $\varphi(\lambda)$  是  $\varphi(A)$  的特征值（其中  $\varphi(\lambda) = a_0 + a_1\lambda + \dots + a_m\lambda^m$  是  $\lambda$  的多项式， $\varphi(A) = a_0E + a_1A + \dots + a_mA^m$  是矩阵  $A$  的多项式）。这是特征值的一个重要性质。

例8设3阶矩阵  $A$  的特征值为1，-1,2，求  $A^{*} + 3A - 2E$  的特征值

解 因  $A$  的特征值全不为0，知  $A$  可逆，故  $A^{*} = |A|A^{-1}$ ，而  $|A| = \lambda_{1}\lambda_{2}\lambda_{3} = -2$ ，所以

$$
A ^ {*} + 3 A - 2 E = - 2 A ^ {- 1} + 3 A - 2 E.
$$

把上式记作  $\varphi(A)$ ，有  $\varphi(\lambda) = -\frac{2}{\lambda} + 3\lambda - 2$ 。这里， $\varphi(A)$  虽不是矩阵多项式，但也具有矩阵多项式的特性，从而可得  $\varphi(A)$  的特征值为  $\varphi(1) = -1, \varphi(-1) = -3, \varphi(2) = 3$ 。

下面介绍特征向量的一些性质

定理2设  $\lambda_1,\lambda_2,\dots ,\lambda_m$  是方阵  $A$  的  $m$  个特征值，  $p_1,p_2,\dots ,p_m$  依次是与之对应的特征向量，如果  $\lambda_1,\lambda_2,\dots ,\lambda_m$  各不相等，则  $p_1,p_2,\dots ,p_m$  线性无关.

证 用数学归纳法.

当  $m = 1$  时，因特征向量  $p_1 \neq 0$  ，故只含一个向量的向量组  $p_1$  线性无关

假设当  $m = k - 1$  时结论成立，要证当  $m = k$  时结论也成立.即假设向量组  $p_1,p_2,\dots ,p_{k - 1}$  线性无关，要证向量组  $p_1,p_2,\dots ,p_k$  线性无关.为此，设有

$$
x _ {1} p _ {1} + x _ {2} p _ {2} + \dots + x _ {k - 1} p _ {k - 1} + x _ {k} p _ {k} = 0, \tag {2}
$$

用  $A$  左乘上式，得

$$
x _ {1} A p _ {1} + x _ {2} A p _ {2} + \dots + x _ {k - 1} A p _ {k - 1} + x _ {k} A p _ {k} = 0,
$$

即

$$
x _ {1} \lambda_ {1} p _ {1} + x _ {2} \lambda_ {2} p _ {2} + \dots + x _ {k - 1} \lambda_ {k - 1} p _ {k - 1} + x _ {k} \lambda_ {k} p _ {k} = 0. \tag {3}
$$

（3）式减去（2）式的  $\lambda_{k}$  倍，得

$$
x _ {1} \left(\lambda_ {1} - \lambda_ {k}\right) p _ {1} + x _ {2} \left(\lambda_ {2} - \lambda_ {k}\right) p _ {2} + \dots + x _ {k - 1} \left(\lambda_ {k - 1} - \lambda_ {k}\right) p _ {k - 1} = 0.
$$

按归纳假设  $p_1, p_2, \dots, p_{k-1}$  线性无关，故  $x_i (\lambda_i - \lambda_k) = 0 (i = 1, 2, \dots, k-1)$ . 而  $\lambda_i - \lambda_k \neq 0 (i = 1, 2, \dots, k-1)$ ，于是得  $x_i = 0 (i = 1, 2, \dots, k-1)$ ，代入（2）式得  $x_k p_k = 0$ ，而  $p_k \neq 0$ ，得  $x_k = 0$ . 因此，向量组  $p_1, p_2, \dots, p_k$  线性无关. 证毕

推论设  $\lambda_{1}$  和  $\lambda_{2}$  是方阵  $A$  的两不同特征值， $\xi_{1}, \xi_{2}, \dots, \xi_{s}$  和  $\eta_{1}, \eta_{2}, \dots, \eta_{t}$  分别是对应于  $\lambda_{1}$  和  $\lambda_{2}$  的线性无关的特征向量，则  $\xi_{1}, \xi_{2}, \dots, \xi_{s}, \eta_{1}, \eta_{2}, \dots, \eta_{t}$  线性无关。（证明留作习题。）

上述推论表明：对应于两个不同特征值的线性无关的特征向量组，合起来仍是线性无关的.这一结论对  $m(\geqslant 2)$  个特征值的情形也成立

例9 设  $\lambda_{1}$  和  $\lambda_{2}$  是矩阵  $A$  的两个不同的特征值，对应的特征向量依次为  $p_{1}$  和  $p_{2}$ ，证明  $p_{1} + p_{2}$  不是  $A$  的特征向量.

证 按题设，有  $A p_{1} = \lambda_{1}p_{1}, A p_{2} = \lambda_{2}p_{2}$ ，故

$$
A \left(\boldsymbol {p} _ {1} + \boldsymbol {p} _ {2}\right) = \lambda_ {1} \boldsymbol {p} _ {1} + \lambda_ {2} \boldsymbol {p} _ {2}.
$$

用反证法，假设  $p_1 + p_2$  是  $A$  的特征向量，则应存在数  $\lambda$  ，使  $A(p_1 + p_2) = \lambda (p_1 + p_2)$ ，于是

$$
\lambda \left(p _ {1} + p _ {2}\right) = \lambda_ {1} p _ {1} + \lambda_ {2} p _ {2},
$$

即

$$
\left(\lambda_ {1} - \lambda\right) p _ {1} + \left(\lambda_ {2} - \lambda\right) p _ {2} = 0,
$$

因  $\lambda_1\neq \lambda_2$  ，按定理2知  $p_1,p_2$  线性无关，故由上式得  $\lambda_{1} - \lambda = \lambda_{2} - \lambda = 0$  ，即  $\lambda_{1} = \lambda_{2}$  与题设矛盾.因此  $p_1 + p_2$  不是  $A$  的特征向量

# §3 相似矩阵

定义7 设  $A, B$  都是  $n$  阶矩阵，若有可逆矩阵  $P$  ，使

$$
P ^ {- 1} A P = B,
$$

则称  $B$  是  $A$  的相似矩阵，或说矩阵  $A$  与  $B$  相似. 对  $A$  进行运算  $P^{-1}AP$  称为对  $A$  进行相似变换，可逆矩阵  $P$  称为把  $A$  变成  $B$  的相似变换矩阵

定理3 若  $n$  阶矩阵  $A$  与  $B$  相似，则  $A$  与  $B$  的特征多项式相同，从而  $A$  与  $B$  的特征值亦相同.

证 因  $A$  与  $B$  相似, 即有可逆矩阵  $P$ , 使  $P^{-1}AP = B$ . 故

$$
\begin{array}{l} | B - \lambda E | = | P ^ {- 1} A P - P ^ {- 1} (\lambda E) P | = | P ^ {- 1} (A - \lambda E) P | \\ = | P ^ {- 1} | | A - \lambda E | | P | = | A - \lambda E |. \\ \end{array}
$$

证毕

推论 若  $n$  阶矩阵  $\mathbf{A}$  与对角矩阵

$$
\boldsymbol {\Lambda} = \left( \begin{array}{c c c c} \lambda_ {1} & & & \\ & \lambda_ {2} & & \\ & & \ddots & \\ & & & \lambda_ {n} \end{array} \right)
$$

相似，则  $\lambda_1, \lambda_2, \dots, \lambda_n$  即是  $A$  的  $n$  个特征值

证 因  $\lambda_1, \lambda_2, \dots, \lambda_n$  即是  $A$  的  $n$  个特征值，由定理3知  $\lambda_1, \lambda_2, \dots, \lambda_n$  也就是  $A$  的  $n$  个特征值. 证毕

在第2章中我们曾指出：若  $A = PBP^{-1}$  ，则  $A^k = PB^k P^{-1}.$  A的多项式

$$
\varphi (\boldsymbol {A}) = \boldsymbol {P} \varphi (\boldsymbol {B}) \boldsymbol {P} ^ {- 1}.
$$

特别，若有可逆矩阵  $P$  使  $P^{-1}AP = A$  为对角矩阵，即若  $\pmb{A}$  相似于对角矩阵  $\pmb{A}$ ，则

$$
A ^ {k} = P A ^ {k} P ^ {- 1}, \varphi (A) = P \varphi (\Lambda) P ^ {- 1}.
$$

而对于对角矩阵  $\pmb{A}$  ，有

$$
\boldsymbol {\Lambda} ^ {k} = \left( \begin{array}{c c c c} \lambda_ {1} ^ {k} & & & \\ & \lambda_ {2} ^ {k} & & \\ & & \ddots & \\ & & & \lambda_ {n} ^ {k} \end{array} \right), \varphi (\boldsymbol {\Lambda}) = \left( \begin{array}{c c c c} \varphi (\lambda_ {1}) & & & \\ & \varphi (\lambda_ {2}) & & \\ & & \ddots & \\ & & & \varphi (\lambda_ {n}) \end{array} \right),
$$

由此可方便地计算  $A$  的多项式  $\varphi(A)$

下面我们要讨论的主要问题是：对  $n$  阶矩阵  $\mathbf{A}$ ，寻求相似变换矩阵  $\pmb{P}$ ，使 $P^{-1}AP = A$  为对角矩阵，这就称为把矩阵  $\mathbf{A}$  对角化

假设已经找到可逆矩阵  $P$  ，使  $P^{-1}AP = A$  为对角矩阵，我们来讨论  $P$  应满足什么关系.

把  $P$  用其列向量表示为

$$
P = \left(p _ {1}, p _ {2}, \dots , p _ {n}\right),
$$

由  $P^{-1}AP = \Lambda$  ，得  $AP = PA$  ，即

$$
\begin{array}{l} \boldsymbol {A} \left(\boldsymbol {p} _ {1}, \boldsymbol {p} _ {2}, \dots , \boldsymbol {p} _ {n}\right) = \left(\boldsymbol {p} _ {1}, \boldsymbol {p} _ {2}, \dots , \boldsymbol {p} _ {n}\right) \left( \begin{array}{l l l l} \lambda_ {1} & & & \\ & \lambda_ {2} & & \\ & & \ddots & \\ & & & \lambda_ {n} \end{array} \right) \\ = \left(\lambda_ {1} p _ {1}, \lambda_ {2} p _ {2}, \dots , \lambda_ {n} p _ {n}\right), \\ \end{array}
$$

于是有

$$
A p _ {i} = \lambda_ {i} p _ {i} (i = 1, 2, \dots , n).
$$

可见  $\lambda_{i}$  是  $A$  的特征值，而  $P$  的列向量  $\pmb{p}_{i}$  就是  $A$  的对应于特征值  $\lambda_{i}$  的特征向量.

反之，由上节知  $A$  恰好有  $n$  个特征值，并可对应地求得  $n$  个特征向量，这  $n$  个特征向量即可构成矩阵  $P$  ，使  $AP = PA$  （因特征向量不是惟一的，所以矩阵  $P$  也不是惟一的，并且  $P$  可能是复矩阵.）

余下的问题是：  $P$  是否可逆？即  $p_1,p_2,\dots ,p_n$  是否线性无关？如果  $P$  可逆，那么便有  $P^{-1}AP = A$  ，即  $A$  与对角矩阵相似.

由上面的讨论即有

定理4  $n$  阶矩阵  $\mathbf{A}$  与对角矩阵相似（即  $\mathbf{A}$  能对角化）的充分必要条件是  $\mathbf{A}$  有  $n$  个线性无关的特征向量.

联系定理2，可得

推论 如果  $n$  阶矩阵  $A$  的  $n$  个特征值互不相等，则  $A$  与对角矩阵相似

当  $A$  的特征方程有重根时，就不一定有  $n$  个线性无关的特征向量，从而不一定能对角化.例如在例6中  $A$  的特征方程有重根，确实找不到3个线性无关的

特征向量，因此例6中的  $A$  不能对角化

例10 设矩阵

$$
\mathbf {A} = \left( \begin{array}{c c c} - 2 & 1 & 1 \\ 0 & 2 & 0 \\ - 4 & 1 & 3 \end{array} \right),
$$

问  $A$  能否对角化？若能，则求可逆矩阵  $P$  和对角矩阵  $\Lambda$  ，使  $P^{-1}AP = \Lambda$

解 先求  $A$  的特征值

$$
\begin{array}{l} | A - \lambda E | = \left| \begin{array}{c c c} - 2 - \lambda & 1 & 1 \\ 0 & 2 - \lambda & 0 \\ - 4 & 1 & 3 - \lambda \end{array} \right| = (2 - \lambda) \left| \begin{array}{c c} - 2 - \lambda & 1 \\ - 4 & 3 - \lambda \end{array} \right| \\ = (2 - \lambda) (\lambda^ {2} - \lambda - 2) = - (\lambda + 1) (\lambda - 2) ^ {2}, \\ \end{array}
$$

所以  $A$  的特征值为  $\lambda_1 = -1, \lambda_2 = \lambda_3 = 2$ .

再求  $A$  的特征向量

当  $\lambda_{1} = -1$  时，解方程  $(A + E)x = 0.$  由

$$
\boldsymbol {A} + \boldsymbol {E} = \left( \begin{array}{c c c} - 1 & 1 & 1 \\ 0 & 3 & 0 \\ - 4 & 1 & 4 \end{array} \right) \sim \left( \begin{array}{c c c} 1 & 0 & - 1 \\ 0 & 1 & 0 \\ 0 & 0 & 0 \end{array} \right),
$$

得对应的特征向量

$$
\boldsymbol {p} _ {1} = \left( \begin{array}{l} 1 \\ 0 \\ 1 \end{array} \right);
$$

当  $\lambda_{2} = \lambda_{3} = 2$  时，解方程  $(A - 2E)x = 0.$  由

$$
\boldsymbol {A} - 2 \boldsymbol {E} = \left( \begin{array}{c c c} - 4 & 1 & 1 \\ 0 & 0 & 0 \\ - 4 & 1 & 1 \end{array} \right) \sim \left( \begin{array}{c c c} - 4 & 1 & 1 \\ 0 & 0 & 0 \\ 0 & 0 & 0 \end{array} \right),
$$

得对应的线性无关特征向量

$$
\boldsymbol {p} _ {2} = \left( \begin{array}{c} 0 \\ 1 \\ - 1 \end{array} \right), \boldsymbol {p} _ {3} = \left( \begin{array}{c} 1 \\ 0 \\ 4 \end{array} \right).
$$

由定理2的推论，知  $p_1,p_2,p_3$  线性无关，再由定理4知  $\mathbf{A}$  可对角化；并且若记

$$
\boldsymbol {P} = \left(\boldsymbol {p} _ {1}, \boldsymbol {p} _ {2}, \boldsymbol {p} _ {3}\right) = \left( \begin{array}{c c c} 1 & 0 & 1 \\ 0 & 1 & 0 \\ 1 & - 1 & 4 \end{array} \right),
$$

则有

$$
P ^ {- 1} A P = \operatorname {d i a g} (- 1, 2, 2).
$$

要注意上式中对角矩阵的对角元的排列次序应与  $P$  中列向量的排列次序一致.

例11 设

$$
\boldsymbol {A} = \left( \begin{array}{c c c} 0 & 0 & 1 \\ 1 & 1 & t \\ 1 & 0 & 0 \end{array} \right),
$$

问  $t$  为何值时，矩阵  $\mathbf{A}$  能对角化？

解  $|A - \lambda E| = \left| \begin{array}{ccc} -\lambda & 0 & 1\\ 1 & 1 - \lambda & t\\ 1 & 0 & -\lambda \end{array} \right| = (1 - \lambda)\left| \begin{array}{cc} -\lambda & 1\\ 1 & -\lambda \end{array} \right| = -(\lambda -1)^2 (\lambda +1),$

得  $\lambda_{1} = -1, \lambda_{2} = \lambda_{3} = 1$ .

当单根  $\lambda_{1} = -1$  时，可求得线性无关的特征向量恰有1个，故矩阵  $A$  可对角化的充分必要条件是对应重根  $\lambda_{2} = \lambda_{3} = 1$  ，有2个线性无关的特征向量，即方程 $(A - E)x = 0$  有2个线性无关的解，亦即系数矩阵  $A - E$  的秩  $R(A - E) = 1$

由

$$
\boldsymbol {A} - \boldsymbol {E} = \left( \begin{array}{c c c} - 1 & 0 & 1 \\ 1 & 0 & t \\ 1 & 0 & - 1 \end{array} \right) \sim \left( \begin{array}{c c c} 1 & 0 & - 1 \\ 0 & 0 & t + 1 \\ 0 & 0 & 0 \end{array} \right),
$$

要  $R(A - E) = 1$  ，得  $t + 1 = 0$  ，即  $t = -1$

因此，当  $t = -1$  时，矩阵  $\mathbf{A}$  能对角化

# § 4 对称矩阵的对角化

一个  $n$  阶矩阵具备什么条件才能对角化？这是一个较复杂的问题.我们对此不进行一般性的讨论，而仅讨论当  $\mathbf{A}$  为对称矩阵的情形

先介绍两个关于对称矩阵的特征值和特征向量的性质

# 性质1 对称矩阵的特征值为实数

证 先介绍一个记号. 设复数矩阵  $X = (x_{ij})$ ， $\overline{x}_{ij}$  为  $x_{ij}$  的共轭复数，记  $\overline{X} = (\overline{x}_{ij})$ ，即  $\overline{X}$  是由  $X$  的对应元素的共轭复数构成的矩阵.

设复数  $\lambda$  为对称矩阵  $A$  的特征值，复向量  $\pmb{x}$  为对应的特征向量，即  $Ax = \lambda x, x \neq 0$ .

用  $\lambda$  表示  $\lambda$  的共轭复数，而  $A$  为实矩阵，有  $A = A$  ，故  $A\overline{x} = \overline{A}\overline{x} = \overline{Ax} = \overline{\lambda x} = \overline{\lambda}\overline{x}$  于是有

$$
\overline {{x}} ^ {\mathrm {T}} A x = \overline {{x}} ^ {\mathrm {T}} (A x) = \overline {{x}} ^ {\mathrm {T}} \lambda x = \lambda \overline {{x}} ^ {\mathrm {T}} x,
$$

及

$$
\overline {{x}} ^ {\mathrm {T}} A x = \left(\overline {{x}} ^ {\mathrm {T}} A ^ {\mathrm {T}}\right) x = \left(A \overline {{x}}\right) ^ {\mathrm {T}} x = \left(\bar {\lambda} \overline {{x}}\right) ^ {\mathrm {T}} x = \bar {\lambda} \overline {{x}} ^ {\mathrm {T}} x,
$$

两式相减，得

$$
(\lambda - \bar {\lambda}) \bar {x} ^ {\top} x = 0,
$$

但因  $x \neq 0$  ，所以

$$
\overline {{x}} ^ {T} x = \sum_ {i = 1} ^ {n} \overline {{x}} _ {i} x _ {i} = \sum_ {i = 1} ^ {n} | x _ {i} | ^ {2} \neq 0,
$$

故  $\lambda -\overline{\lambda} = 0$  ，即  $\lambda = \overline{\lambda}$  ，这就说明  $\lambda$  是实数

证毕

显然，当特征值  $\lambda_{i}$  为实数时，齐次线性方程组

$$
(A - \lambda_ {i} E) x = 0
$$

是实系数方程组，由  $|A - \lambda_i E| = 0$  知必有实的基础解系，所以对应的特征向量可以取实向量.

性质2设  $\lambda_1,\lambda_2$  是对称矩阵  $A$  的两个特征值，  $p_1,p_2$  是对应的特征向量若  $\lambda_1\neq \lambda_2$  ，则  $p_1$  与  $p_2$  正交

证  $\lambda_{1}p_{1} = Ap_{1},\lambda_{2}p_{2} = Ap_{2},\lambda_{1}\neq \lambda_{2}.$

因  $A$  对称，故  $\lambda_1p_1^{\mathrm{T}} = (\lambda_p)^{\mathrm{T}} = (Ap_1)^{\mathrm{T}} = p_1^{\mathrm{T}}A^{\mathrm{T}} = p_1^{\mathrm{T}}A$  ，于是

$$
\lambda_ {1} \boldsymbol {p} _ {1} ^ {\mathrm {T}} \boldsymbol {p} _ {2} = \boldsymbol {p} _ {1} ^ {\mathrm {T}} A \boldsymbol {p} _ {2} = \boldsymbol {p} _ {1} ^ {\mathrm {T}} (\lambda_ {2} \boldsymbol {p} _ {2}) = \lambda_ {2} \boldsymbol {p} _ {1} ^ {\mathrm {T}} \boldsymbol {p} _ {2},
$$

即

$$
\left(\lambda_ {1} - \lambda_ {2}\right) p _ {1} ^ {\mathrm {T}} p _ {2} = 0.
$$

但  $\lambda_1 \neq \lambda_2$ ，故  $p_1^{\top} p_2 = 0$ ，即  $p_1$  与  $p_2$  正交

证毕

定理5设  $A$  为  $n$  阶对称矩阵，则必有正交矩阵  $P$  ，使  $P^{-1}AP = P^{\mathrm{T}}AP = A$  ，其中  $\pmb{A}$  是以  $A$  的  $n$  个特征值为对角元的对角矩阵

此定理不予证明.

推论 设  $A$  为  $n$  阶对称矩阵， $\lambda$  是  $A$  的特征方程的  $k$  重根，则矩阵  $A - \lambda E$  的秩  $R(A - \lambda E) = n - k$ ，从而对应特征值  $\lambda$  恰有  $k$  个线性无关的特征向量。

证 按定理5知对称矩阵  $A$  与对角矩阵  $\Lambda = \mathrm{diag}(\lambda_1, \dots, \lambda_n)$  相似，从而  $A - \lambda E$  与  $A - \lambda E = \mathrm{diag}(\lambda_1 - \lambda_2, \dots, \lambda_n - \lambda)$  相似. 当  $\lambda$  是  $A$  的  $k$  重特征根时， $\lambda_1, \dots, \lambda_n$  这  $n$  个特征值中有  $k$  个等于  $\lambda$ ，有  $n - k$  个不等于  $\lambda$ ，从而对角矩阵  $A - \lambda E$  的对角元恰有  $k$  个等于0，于是  $R(A - \lambda E) = n - k$ . 而  $R(A - \lambda E) = R(A - \lambda E)$ ，所以  $R(A - \lambda E) = n - k$ . 证毕

依据定理5及其推论，我们有下述把对称矩阵  $A$  对角化的步骤：

（i）求出  $\mathbf{A}$  的全部互不相等的特征值  $\lambda_1, \dots, \lambda_s$ ，它们的重数依次为  $k_1, \dots, k_s$  ( $k_1 + \dots + k_s = n$ ).

（ii）对每个  $k_{i}$  重特征值  $\lambda_{i}$ ，求方程  $(A - \lambda_{i}E)x = 0$  的基础解系，得  $k_{i}$  个线性无关的特征向量.再把它们正交化、单位化，得  $k_{i}$  个两两正交的单位特征向量因  $k_{1} + \dots - k_{s} = n$  ，故总共可得  $n$  个两两正交的单位特征向量

（iii）把这  $n$  个两两正交的单位特征向量构成正交矩阵  $\pmb{P}$  ，便有  $P^{-1}AP = P^{\mathrm{T}}AP = A.$  注意  $\pmb{\Lambda}$  中对角元的排列次序应与  $\pmb{P}$  中列向量的排列次序相对应.

例12 设

$$
\boldsymbol {A} = \left( \begin{array}{c c c} 0 & - 1 & 1 \\ - 1 & 0 & 1 \\ 1 & 1 & 0 \end{array} \right),
$$

求一个正交矩阵  $P$  ，使  $P^{-1}AP = A$  为对角矩阵

解 由

$$
\begin{array}{l} | A - \lambda E | = \left| \begin{array}{r r r} - \lambda & - 1 & 1 \\ - 1 & - \lambda & 1 \\ 1 & 1 & - \lambda \end{array} \right| \stackrel {r _ {1} - r _ {2}} {=} \left| \begin{array}{r r r} 1 - \lambda & \lambda - 1 & 0 \\ - 1 & - \lambda & 1 \\ 1 & 1 & - \lambda \end{array} \right| \stackrel {c _ {2} + c _ {1}} {=} \left| \begin{array}{r r r} 1 - \lambda & 0 & 0 \\ - 1 & - 1 - \lambda & 1 \\ 1 & 2 & - \lambda \end{array} \right| \\ = (1 - \lambda) (\lambda^ {2} + \lambda - 2) = - (\lambda - 1) ^ {2} (\lambda + 2), \\ \end{array}
$$

求得  $A$  的特征值为  $\lambda_1 = -2, \lambda_2 = \lambda_3 = 1$ .

对应  $\lambda_{1} = -2$  ，解方程  $(A + 2E)x = 0$  ，由

$$
A + 2 E = \left( \begin{array}{c c c} 2 & - 1 & 1 \\ - 1 & 2 & 1 \\ 1 & 1 & 2 \end{array} \right) \sim \left( \begin{array}{c c c} 1 & 0 & 1 \\ 0 & 1 & 1 \\ 0 & 0 & 0 \end{array} \right),
$$

得基础解系  $\pmb{\xi}_{1} = \begin{pmatrix} -1 \\ -1 \\ 1 \end{pmatrix}$ . 将  $\xi_{1}$  单位化, 得  $p_{1} = \frac{1}{\sqrt{3}} \begin{pmatrix} -1 \\ -1 \\ 1 \end{pmatrix}$ .

对应  $\lambda_{2} = \lambda_{3} = 1$  ，解方程  $(A - E)x = 0$  ，由

$$
A - E = \left( \begin{array}{c c c} - 1 & - 1 & 1 \\ - 1 & - 1 & 1 \\ 1 & 1 & - 1 \end{array} \right) \sim \left( \begin{array}{c c c} 1 & 1 & - 1 \\ 0 & 0 & 0 \\ 0 & 0 & 0 \end{array} \right),
$$

得基础解系  $\pmb{\xi}_{2} = \begin{pmatrix} -1 \\ 1 \\ 0 \end{pmatrix}, \pmb{\xi}_{3} = \begin{pmatrix} 1 \\ 0 \\ 1 \end{pmatrix}$ .

将  $\xi_{2},\xi_{3}$  正交化：取  $\pmb {\eta}_2 = \pmb {\xi}_2$

$$
\boldsymbol {\eta} _ {3} = \boldsymbol {\xi} _ {3} - \frac {[ \boldsymbol {\eta} _ {2} , \boldsymbol {\xi} _ {3} ]}{\| \boldsymbol {\eta} _ {2} \| ^ {2}} \boldsymbol {\eta} _ {2} = \left( \begin{array}{l} 1 \\ 0 \\ 1 \end{array} \right) + \frac {1}{2} \left( \begin{array}{c} - 1 \\ 1 \\ 0 \end{array} \right) = \frac {1}{2} \left( \begin{array}{l} 1 \\ 1 \\ 2 \end{array} \right).
$$

再将  $\pmb{\eta}_{2},\pmb{\eta}_{3}$  单位化，得  $p_2 = \frac{1}{\sqrt{2}}\left( \begin{array}{c} - 1\\ 1\\ 0 \end{array} \right),p_3 = \frac{1}{\sqrt{6}}\left( \begin{array}{c}1\\ 1\\ 2 \end{array} \right).$

将  $p_1, p_2, p_3$  构成正交矩阵

$$
\boldsymbol {P} = \left(\boldsymbol {p} _ {1}, \boldsymbol {p} _ {2}, \boldsymbol {p} _ {3}\right) = \left( \begin{array}{c c c} - \frac {1}{\sqrt {3}} & - \frac {1}{\sqrt {2}} & \frac {1}{\sqrt {6}} \\ - \frac {1}{\sqrt {3}} & \frac {1}{\sqrt {2}} & \frac {1}{\sqrt {6}} \\ \frac {1}{\sqrt {3}} & 0 & \frac {2}{\sqrt {6}} \end{array} \right),
$$

有

$$
P ^ {- 1} A P = P ^ {\mathrm {T}} A P = \Lambda = \left( \begin{array}{c c c} - 2 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 1 \end{array} \right).
$$

例13 设  $A = \begin{pmatrix} 2 & -1 \\ -1 & 2 \end{pmatrix}$ , 求  $A^n$ .

解 因  $A$  对称, 故  $A$  可对角化, 即有可逆矩阵  $P$  及对角矩阵  $\Lambda$ , 使  $P^{-1}AP = A$ . 于是  $A = PAP^{-1}$ , 从而  $A^n = PAn^n P^{-1}$ . 由

$$
| A - \lambda E | = \left| \begin{array}{c c} 2 - \lambda & - 1 \\ - 1 & 2 - \lambda \end{array} \right| = \lambda^ {2} - 4 \lambda + 3 = (\lambda - 1) (\lambda - 3),
$$

得  $A$  的特征值  $\lambda_1 = 1, \lambda_2 = 3$ . 于是

$$
\Lambda = \left( \begin{array}{c c} 1 & 0 \\ 0 & 3 \end{array} \right), \quad \Lambda^ {n} = \left( \begin{array}{c c} 1 & 0 \\ 0 & 3 ^ {n} \end{array} \right).
$$

对应  $\lambda_{1} = 1$  ，由  $A - E = \left( \begin{array}{cc}1 & -1\\ -1 & 1 \end{array} \right)\sim \left( \begin{array}{cc}1 & -1\\ 0 & 0 \end{array} \right)$  得  $\xi_{1} = \binom{1}{1}$

对应  $\lambda_{2} = 3$  ，由  $A - 3E = \begin{pmatrix} -1 & -1 \\ -1 & -1 \end{pmatrix} \sim \begin{pmatrix} 1 & 1 \\ 0 & 0 \end{pmatrix}$  得  $\xi_{2} = \begin{pmatrix} 1 \\ -1 \end{pmatrix}$ .

并有  $P = (\pmb{\xi}_1, \pmb{\xi}_2) = \begin{pmatrix} 1 & 1 \\ 1 & -1 \end{pmatrix}$ , 再求出  $P^{-1} = \frac{1}{2} \begin{pmatrix} 1 & 1 \\ 1 & -1 \end{pmatrix}$ . 于是

$$
\boldsymbol {A} ^ {n} = \boldsymbol {P} \boldsymbol {\Lambda} ^ {n} \boldsymbol {P} ^ {- 1} = \frac {1}{2} \left( \begin{array}{l l} 1 & 1 \\ 1 & - 1 \end{array} \right) \left( \begin{array}{l l} 1 & 0 \\ 0 & 3 ^ {n} \end{array} \right) \left( \begin{array}{l l} 1 & 1 \\ 1 & - 1 \end{array} \right) = \frac {1}{2} \left( \begin{array}{l l} 1 + 3 ^ {n} & 1 - 3 ^ {n} \\ 1 - 3 ^ {n} & 1 + 3 ^ {n} \end{array} \right).
$$

# § 5 二次型及其标准形

在解析几何中，为了便于研究二次曲线

$$
a x ^ {2} + b x y + c y ^ {2} = 1 \tag {4}
$$

的几何性质，可以选择适当的坐标旋转变换

$$
\left\{ \begin{array}{l} x = x ^ {\prime} \cos \theta - y ^ {\prime} \sin \theta , \\ y = x ^ {\prime} \sin \theta + y ^ {\prime} \cos \theta , \end{array} \right.
$$

把方程（4）化为标准形

$$
m x ^ {\prime 2} + n y ^ {\prime 2} = 1.
$$

（4）式的左边是一个二次齐次多项式，从代数学的观点看，化标准形的过程就是通过变量的线性变换化简一个二次齐次多项式，使它只含有平方项。这样一个问题，在许多理论问题或实际问题中常会遇到。现在我们把这类问题一般化，讨论  $n$  个变量的二次齐次多项式的化简问题。

定义8 含有  $n$  个变量  $x_{1}, x_{2}, \dots, x_{n}$  的二次齐次函数

$$
\begin{array}{l} f \left(x _ {1}, x _ {2}, \dots , x _ {n}\right) = a _ {1 1} x _ {1} ^ {2} + a _ {2 2} x _ {2} ^ {2} + \dots + a _ {n n} x _ {n} ^ {2} + \\ 2 a _ {1 2} x _ {1} x _ {2} + 2 a _ {1 3} x _ {1} x _ {3} + \dots + 2 a _ {n - 1, n} x _ {n - 1} x _ {n} \tag {5} \\ \end{array}
$$

称为二次型.

当  $j > i$  时，取  $a_{ji} = a_{ij}$  ，则  $2a_{ij}x_i x_j = a_{ij}x_i x_j + a_{ji}x_j x_i$  ，于是（5）式可写成

$$
\begin{array}{l} f = a _ {1 1} x _ {1} ^ {2} + a _ {1 2} x _ {1} x _ {2} + \dots + a _ {1 n} x _ {1} x _ {n} + a _ {2 1} x _ {2} x _ {1} + a _ {2 2} x _ {2} ^ {2} + \dots + a _ {2 n} x _ {2} x _ {n} + \dots + \\ a _ {n 1} x _ {n} x _ {1} + a _ {n 2} x _ {n} x _ {2} + \dots + a _ {n n} x _ {n} ^ {2} \\ = \sum_ {i, j = 1} ^ {n} a _ {i j} x _ {i} x _ {j}. \tag {6} \\ \end{array}
$$

对于二次型，我们讨论的主要问题是：寻求可逆的线性变换

$$
\left\{ \begin{array}{l} x _ {1} = c _ {1 1} y _ {1} + c _ {1 2} y _ {2} + \dots + c _ {1 n} y _ {n}, \\ x _ {2} = c _ {2 1} y _ {1} + c _ {2 2} y _ {2} + \dots + c _ {2 n} y _ {n}, \\ \dots \dots \dots \dots \\ x _ {n} = c _ {n 1} y _ {1} + c _ {n 2} y _ {2} + \dots + c _ {n n} y _ {n}, \end{array} \right. \tag {7}
$$

使二次型只含平方项，也就是用（7）式代入（5）式，能使

$$
f = k _ {1} y _ {1} ^ {2} + k _ {2} y _ {2} ^ {2} + \dots + k _ {n} y _ {n} ^ {2},
$$

这种只含平方项的二次型，称为二次型的标准形（或法式）

如果标准形的系数  $k_{1}, k_{2}, \dots, k_{n}$  只在  $1, -1, 0$  三个数中取值，也就是用（7）式代入（5）式，能使

$$
f = y _ {1} ^ {2} + \dots + y _ {p} ^ {2} - y _ {p + 1} ^ {2} - \dots - y _ {r} ^ {2},
$$

则称上式为二次型的规范形

当  $a_{ij}$  为复数时， $f$  称为复二次型；当  $a_{ij}$  为实数时， $f$  称为实二次型。这里，我们仅讨论实二次型，所求的线性变换（7）也限于实系数范围。

利用矩阵，二次型(6)可表示为

$$
f = x _ {1} \left(a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n}\right) + x _ {2} \left(a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n}\right) + \dots +
$$

$$
\begin{array}{l} x _ {n} \left(a _ {n 1} x _ {1} + a _ {n 2} x _ {2} + \dots + a _ {n n} x _ {n}\right) \\ = \left(x _ {1}, x _ {2}, \dots , x _ {n}\right) \left( \begin{array}{c} a _ {1 1} x _ {1} + a _ {1 2} x _ {2} + \dots + a _ {1 n} x _ {n} \\ a _ {2 1} x _ {1} + a _ {2 2} x _ {2} + \dots + a _ {2 n} x _ {n} \\ \vdots \\ a _ {n 1} x _ {1} + a _ {n 2} x _ {2} + \dots + a _ {n n} x _ {n} \end{array} \right) \\ = \left(x _ {1}, x _ {2}, \dots , x _ {n}\right) \left( \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right) \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right), \\ \end{array}
$$

记

$$
\boldsymbol {A} = \left( \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right), \boldsymbol {x} = \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right),
$$

则二次型可用矩阵记作

$$
f = \boldsymbol {x} ^ {\mathrm {T}} A \boldsymbol {x}, \tag {8}
$$

其中  $A$  为对称矩阵

例如，二次型  $f = x^{2} - 3z^{2} - 4xy + yz$  用矩阵记号写出来，就是

$$
f = (x, y, z) \left( \begin{array}{c c c} 1 & - 2 & 0 \\ - 2 & 0 & \frac {1}{2} \\ 0 & \frac {1}{2} & - 3 \end{array} \right) \left( \begin{array}{l} x \\ y \\ z \end{array} \right).
$$

任给一个二次型，就惟一地确定一个对称矩阵；反之，任给一个对称矩阵，也可惟一地确定一个二次型。这样，二次型与对称矩阵之间存在一一对应的关系。因此，我们把对称矩阵  $A$  叫做二次型  $f$  的矩阵，也把  $f$  叫做对称矩阵  $A$  的二次型。对称矩阵  $A$  的秩就叫做二次型  $f$  的秩。

记  $C = (c_{ij})$  ，把可逆变换（7）记作

$$
x = C y,
$$

代入（8）式，有  $f = x^{\mathrm{T}}Ax = (Cy)^{\mathrm{T}}ACy = y^{\mathrm{T}}(C^{\mathrm{T}}AC)y.$

定义9 设  $A$  和  $B$  是  $n$  阶矩阵，若有可逆矩阵  $C$ ，使  $B = C^{\mathrm{T}}AC$ ，则称矩阵  $A$  与  $B$  合同.

显然，若  $A$  为对称矩阵，则  $B = C^{\mathrm{T}}AC$  也为对称矩阵，且  $R(B) = R(A)$ 。事实上，

$$
\boldsymbol {B} ^ {\mathrm {T}} = \left(\boldsymbol {C} ^ {\mathrm {T}} \boldsymbol {A} \boldsymbol {C}\right) ^ {\mathrm {T}} = \boldsymbol {C} ^ {\mathrm {T}} \boldsymbol {A} ^ {\mathrm {T}} \boldsymbol {C} = \boldsymbol {C} ^ {\mathrm {T}} \boldsymbol {A} \boldsymbol {C} = \boldsymbol {B},
$$

即  $\pmb{B}$  为对称矩阵. 又因  $B = C^{\mathrm{T}}AC$  ，而  $C$  可逆，从而  $C^{\mathrm{T}}$  也可逆，由矩阵秩的性质即知  $R(B) = R(A)$

由此可知，经可逆变换  $x = Cy$  后，二次型  $f$  的矩阵由  $\mathbf{A}$  变为与  $\mathbf{A}$  合同的矩阵 $C^{\mathrm{T}}AC$  ，且二次型的秩不变.

要使二次型  $f$  经可逆变换  $x = Cy$  变成标准形，这就是要使

$$
\begin{array}{l} y ^ {\mathrm {T}} C ^ {\mathrm {T}} A C y = k _ {1} y _ {1} ^ {2} + k _ {2} y _ {2} ^ {2} + \dots + k _ {n} y _ {n} ^ {2} \\ = \left(y _ {1}, y _ {2}, \dots , y _ {n}\right) \left( \begin{array}{c c c c} k _ {1} & & & \\ & k _ {2} & & \\ & & \ddots & \\ & & & k _ {n} \end{array} \right) \left( \begin{array}{c} y _ {1} \\ y _ {2} \\ \vdots \\ y _ {n} \end{array} \right), \\ \end{array}
$$

也就是要使  $C^{\mathrm{T}}AC$  成为对角矩阵.因此，我们的主要问题就是：对于对称矩阵  $\mathbf{A}$  寻求可逆矩阵  $c$  ，使  $C^\mathrm{T}AC$  为对角矩阵.这个问题称为把对称矩阵  $\mathbf{A}$  合同对角化.

由上节定理5知，任给对称矩阵  $A$  ，总有正交矩阵  $P$  ，使  $P^{-1}AP = A$  ，即 $P^{\mathrm{T}}AP = A.$  把此结论应用于二次型，即有

定理6 任给二次型  $f = \sum_{i,j=1}^{n} a_{ij} x_i x_j$  ( $a_{ij} = a_{ji}$ ), 总有正交变换  $x = Py$ , 使  $f$  化为标准形

$$
f = \lambda_ {1} y _ {1} ^ {2} + \lambda_ {2} y _ {2} ^ {2} + \dots + \lambda_ {n} y _ {n} ^ {2},
$$

其中  $\lambda_1, \lambda_2, \dots, \lambda_n$  是  $f$  的矩阵  $A = (a_{ij})$  的特征值.

推论 任给  $n$  元二次型  $f(\boldsymbol{x}) = \boldsymbol{x}^{\mathrm{T}}\boldsymbol{A}\boldsymbol{x}$  ( $A^{\mathrm{T}} = A$ ), 总有可逆变换  $\boldsymbol{x} = \boldsymbol{C}\boldsymbol{z}$ , 使  $f(\boldsymbol{C}\boldsymbol{z})$  为规范形.

证 按定理6，有

$$
f (\boldsymbol {P} \mathbf {y}) = \boldsymbol {y} ^ {\mathrm {T}} \boldsymbol {\Lambda} \boldsymbol {y} = \lambda_ {1} y _ {1} ^ {2} + \dots + \lambda_ {n} y _ {n} ^ {2},
$$

设二次型  $f$  的秩为  $r$  ，则特征值  $\lambda_{i}$  中恰有  $r$  个不为0，无妨设  $\lambda_1,\dots ,\lambda_r$  不等于0， $\lambda_{r + 1} = \dots = \lambda_n = 0$  ，令

$$
\boldsymbol {K} = \left( \begin{array}{c c c c c} k _ {1} & & & & \\ & k _ {2} & & \\ & & \ddots & & \\ & & & k _ {n} \end{array} \right),
$$

其中

$$
k _ {i} = \left\{ \begin{array}{c c} \frac {1}{\sqrt {| \lambda_ {i} |}}, i \leqslant r, \\ 1, & i > r, \end{array} \right.
$$

则  $K$  可逆，变换  $y = Kz$  把  $f(Py)$  化为

$$
f (\boldsymbol {P} \boldsymbol {K} z) = z ^ {\mathrm {T}} \boldsymbol {K} ^ {\mathrm {T}} \boldsymbol {P} ^ {\mathrm {T}} \boldsymbol {A} \boldsymbol {P} \boldsymbol {K} z = z ^ {\mathrm {T}} \boldsymbol {K} ^ {\mathrm {T}} \boldsymbol {A} \boldsymbol {K} z,
$$

而

$$
\boldsymbol {K} ^ {\mathrm {T}} \boldsymbol {\Lambda} \boldsymbol {K} = \operatorname {d i a g} \left(\frac {\lambda_ {1}}{| \lambda_ {1} |}, \dots , \frac {\lambda_ {r}}{| \lambda_ {r} |}, 0, \dots , 0\right),
$$

记  $C = PK$  ，即知可逆变换  $x = Cz$  把  $f$  化成规范形

$$
f (C z) = \frac {\lambda_ {1}}{| \lambda_ {1} |} z _ {1} ^ {2} + \dots + \frac {\lambda_ {r}}{| \lambda_ {r} |} z _ {r} ^ {2}.
$$

证毕

例14 求一个正交变换  $x = Py$  ，把二次型

$$
f = - 2 x _ {1} x _ {2} + 2 x _ {1} x _ {3} + 2 x _ {2} x _ {3}.
$$

化为标准形.

解二次型  $f$  的矩阵为

$$
\boldsymbol {A} = \left( \begin{array}{c c c} 0 & - 1 & 1 \\ - 1 & 0 & 1 \\ 1 & 1 & 0 \end{array} \right),
$$

这与例12所给矩阵相同. 按例12的结果, 有正交矩阵

$$
\boldsymbol {P} = \left( \begin{array}{c c c} - \frac {1}{\sqrt {3}} & - \frac {1}{\sqrt {2}} & \frac {1}{\sqrt {6}} \\ - \frac {1}{\sqrt {3}} & \frac {1}{\sqrt {2}} & \frac {1}{\sqrt {6}} \\ \frac {1}{\sqrt {3}} & 0 & \frac {2}{\sqrt {6}} \end{array} \right),
$$

使

$$
\boldsymbol {P} ^ {\mathrm {T}} \boldsymbol {A} \boldsymbol {P} = \boldsymbol {\Lambda} = \left( \begin{array}{c c c} - 2 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 1 \end{array} \right),
$$

于是有正交变换

$$
\left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \end{array} \right) = \left( \begin{array}{c c c} - \frac {1}{\sqrt {3}} & - \frac {1}{\sqrt {2}} & \frac {1}{\sqrt {6}} \\ - \frac {1}{\sqrt {3}} & \frac {1}{\sqrt {2}} & \frac {1}{\sqrt {6}} \\ \frac {1}{\sqrt {3}} & 0 & \frac {2}{\sqrt {6}} \end{array} \right) \left( \begin{array}{l} y _ {1} \\ y _ {2} \\ y _ {3} \end{array} \right),
$$

把二次型  $f$  化成标准形

$$
f = - 2 y _ {1} ^ {2} + y _ {2} ^ {2} + y _ {3} ^ {2}.
$$

如果要把二次型  $f$  化成规范形，只需令

$$
\left\{ \begin{array}{l} y _ {1} = \frac {1}{\sqrt {2}} z _ {1}, \\ y _ {2} = z _ {2}, \\ y _ {3} = z _ {3}, \end{array} \right.
$$

即得  $f$  的规范形

$$
f = - z _ {1} ^ {2} + z _ {2} ^ {2} + z _ {3} ^ {2}.
$$

# § 6 用配方法化二次型成标准形

用正交变换化二次型成标准形，具有保持几何形状不变的优点。如果不限于用正交变换，那么还可以有多种方法（对应有多个可逆的线性变换）把二次型化成标准形。这里只介绍拉格朗日配方法，下面举例来说明这种方法。

例15 化二次型

$$
f = x _ {1} ^ {2} + 2 x _ {2} ^ {2} + 5 x _ {3} ^ {2} + 2 x _ {1} x _ {2} + 2 x _ {1} x _ {3} + 6 x _ {2} x _ {3}
$$

成标准形，并求所用的变换矩阵

解由于  $f$  中含变量  $x_{1}$  的平方项，故把含  $x_{1}$  的项归并起来，配方可得

$$
\begin{array}{l} f = x _ {1} ^ {2} + 2 x _ {1} x _ {2} + 2 x _ {1} x _ {3} + 2 x _ {2} ^ {2} + 5 x _ {3} ^ {2} + 6 x _ {2} x _ {3} \\ = \left(x _ {1} + x _ {2} + x _ {3}\right) ^ {2} - x _ {2} ^ {2} - x _ {3} ^ {2} - 2 x _ {2} x _ {3} + 2 x _ {2} ^ {2} + 5 x _ {3} ^ {2} + 6 x _ {2} x _ {3} \\ = \left(x _ {1} + x _ {2} + x _ {3}\right) ^ {2} + x _ {2} ^ {2} + 4 x _ {2} x _ {3} + 4 x _ {3} ^ {2}, \\ \end{array}
$$

上式右端除第一项外已不再含  $x_{1}$  继续配方，可得

$$
f = \left(x _ {1} + x _ {2} + x _ {3}\right) ^ {2} + \left(x _ {2} + 2 x _ {3}\right) ^ {2}.
$$

令  $\left\{ \begin{array}{l} y_{1} = x_{1} + x_{2} + x_{3}, \\ y_{2} = x_{2} + 2x_{3}, \end{array} \right.$  即  $\left\{ \begin{array}{l} x_{1} = y_{1} - y_{2} + y_{3}, \\ x_{2} = y_{2} - 2y_{3}, \end{array} \right.$  就把  $f$  化成标准形（规范形） $f = y_1^2 + y_2^2$ ，所用变换矩

阵为

$$
C = \left( \begin{array}{c c c} 1 & - 1 & 1 \\ 0 & 1 & - 2 \\ 0 & 0 & 1 \end{array} \right) (| C | = 1 \neq 0).
$$

例16 化二次型

$$
f = 2 x _ {1} x _ {2} + 2 x _ {1} x _ {3} - 6 x _ {2} x _ {3}
$$

成规范形，并求所用的变换矩阵

解 在  $f$  中不含平方项. 由于含有  $x_{1}x_{2}$  乘积项, 故令

$$
\left\{ \begin{array}{l} x _ {1} = y _ {1} + y _ {2}, \\ x _ {2} = y _ {1} - y _ {2}, \\ x _ {3} = y _ {3}, \end{array} \right.
$$

代入可得

$$
f = 2 y _ {1} ^ {2} - 2 y _ {2} ^ {2} - 4 y _ {1} y _ {3} + 8 y _ {2} y _ {3}.
$$

再配方，得

$$
f = 2 \left(y _ {1} - y _ {3}\right) ^ {2} - 2 \left(y _ {2} - 2 y _ {3}\right) ^ {2} + 6 y _ {3} ^ {2}.
$$

令  $\left\{ \begin{array}{l} z_{1} = \sqrt{2} (y_{1} - y_{3}), \\ z_{2} = \sqrt{2} (y_{2} - 2y_{3}), \\ z_{3} = \sqrt{6} y_{3}, \end{array} \right.$  即  $\left\{ \begin{array}{l} y_{1} = \frac{1}{\sqrt{2}} z_{1} + \frac{1}{\sqrt{6}} z_{3}, \\ y_{2} = \frac{1}{\sqrt{2}} z_{2} + \frac{2}{\sqrt{6}} z_{3}, \\ y_{3} = \frac{1}{\sqrt{6}} z_{3}, \end{array} \right.$  就把  $f$  化成规范形

$$
f = z _ {1} ^ {2} - z _ {2} ^ {2} + z _ {3} ^ {2},
$$

所用变换矩阵为

$$
C = \left( \begin{array}{c c c} 1 & 1 & 0 \\ 1 & - 1 & 0 \\ 0 & 0 & 1 \end{array} \right) \left( \begin{array}{c c c} \frac {1}{\sqrt {2}} & 0 & \frac {1}{\sqrt {6}} \\ 0 & \frac {1}{\sqrt {2}} & \frac {2}{\sqrt {6}} \\ 0 & 0 & \frac {1}{\sqrt {6}} \end{array} \right) = \left( \begin{array}{c c c} \frac {1}{\sqrt {2}} & \frac {1}{\sqrt {2}} & \frac {3}{\sqrt {6}} \\ \frac {1}{\sqrt {2}} & - \frac {1}{\sqrt {2}} & - \frac {1}{\sqrt {6}} \\ 0 & 0 & \frac {1}{\sqrt {6}} \end{array} \right) (| C | = - \frac {1}{\sqrt {6}} \neq 0).
$$

一般地，任何二次型都可用上面两例的方法找到可逆变换，把二次型化成标准形（或规范形）.

# § 7 正定二次型

二次型的标准形显然不是惟一的，只是标准形中所含项数是确定的（即是二次型的秩）。不仅如此，在限定变换为实变换时，标准形中正系数的个数是不变的（从而负系数的个数也不变），也就是有

定理7 设二次型  $f = x^{\mathrm{T}}Ax$  的秩为  $r$ ，且有两个可逆变换

$$
x = C y \quad {\text {及}} \quad x = P z
$$

使

$$
f = k _ {1} y _ {1} ^ {2} + k _ {2} y _ {2} ^ {2} + \dots + k _ {r} y _ {r} ^ {2} \quad (k _ {i} \neq 0)
$$

及

$$
f = \lambda_ {1} z _ {1} ^ {2} + \lambda_ {2} z _ {2} ^ {2} + \dots + \lambda_ {r} z _ {r} ^ {2} \quad (\lambda_ {i} \neq 0),
$$

则  $k_{1},\dots ,k_{r}$  中正数的个数与  $\lambda_1,\dots ,\lambda_r$  中正数的个数相等

这个定理称为惯性定理，这里不予证明

二次型的标准形中正系数的个数称为二次型的正惯性指数，负系数的个数称为负惯性指数。若二次型  $f$  的正惯性指数为  $p$ ，秩为  $r$ ，则  $f$  的规范形便可确定为

$$
f = y _ {1} ^ {2} + \dots + y _ {p} ^ {2} - y _ {p + 1} ^ {2} - \dots - y _ {r} ^ {2}.
$$

科学技术上用得较多的二次型是正惯性指数为  $n$  或负惯性指数为  $n$  的  $n$  元二次型，我们有下述定义.

定义10 设二次型  $f(x) = x^{\mathrm{T}}Ax$ ，如果对任何  $x \neq 0$ ，都有  $f(x) > 0$  （显然  $f(0) = 0$ ），则称  $f$  为正定二次型，并称对称矩阵  $A$  是正定的；如果对任何  $x \neq 0$  都有  $f(x) < 0$ ，则称  $f$  为负定二次型，并称对称矩阵  $A$  是负定的。

定理8  $n$  元二次型  $f = x^{\mathrm{T}}Ax$  为正定的充分必要条件是：它的标准形的  $n$  个系数全为正，即它的规范形的  $n$  个系数全为1，亦即它的正惯性指数等于  $n$

证 设可逆变换  $x = Cy$  使

$$
f (\boldsymbol {x}) = f (\boldsymbol {C y}) = \sum_ {i = 1} ^ {n} k _ {i} y _ {i} ^ {2}.
$$

先证充分性.设  $k_{i} > 0(i = 1,\dots ,n)$  .任给  $\pmb {x}\neq \mathbf{0}$  ，则  $y = C^{-1}x\neq 0$  ，故

$$
f (\boldsymbol {x}) = \sum_ {i = 1} ^ {n} k _ {i} y _ {i} ^ {2} > 0.
$$

再证必要性. 用反证法. 假设有  $k_s \leqslant 0$ , 则当  $y = e_s$  (单位坐标向量) 时,  $f(Ce_s) = k_s \leqslant 0$ . 显然  $Ce_s \neq 0$ , 这与  $f$  为正定相矛盾. 这就证明了  $k_i > 0$  ( $i = 1, \dots, n$ ). 证毕

推论 对称矩阵  $A$  为正定的充分必要条件是： $A$  的特征值全为正.

定理9 对称矩阵  $A$  为正定的充分必要条件是： $A$  的各阶主子式都为正，即

$$
a _ {1 1} > 0, \quad \left| \begin{array}{l l} a _ {1 1} & a _ {1 2} \\ a _ {2 1} & a _ {2 2} \end{array} \right| > 0, \dots , \quad \left| \begin{array}{c c c} a _ {1 1} & \dots & a _ {1 n} \\ \vdots & & \vdots \\ a _ {n 1} & \dots & a _ {n n} \end{array} \right| > 0,
$$

对称矩阵  $A$  为负定的充分必要条件是：奇数阶主子式为负，而偶数阶主子式为正，即

$$
(- 1) ^ {r} \left| \begin{array}{c c c} a _ {1 1} & \dots & a _ {1 r} \\ \vdots & & \vdots \\ a _ {r 1} & \dots & a _ {r r} \end{array} \right| > 0 (r = 1, 2, \dots , n).
$$

这个定理称为赫尔维茨定理，这里不予证明

例17 判定二次型  $f = -5x^{2} - 6y^{2} - 4z^{2} + 4xy + 4xz$  的正定性.

解  $f$  的矩阵为

$$
\boldsymbol {A} = \left( \begin{array}{c c c} - 5 & 2 & 2 \\ 2 & - 6 & 0 \\ 2 & 0 & - 4 \end{array} \right),
$$

其中

$$
a _ {1 1} = - 5 <   0, \left| \begin{array}{l l} a _ {1 1} & a _ {1 2} \\ a _ {2 1} & a _ {2 2} \end{array} \right| = \left| \begin{array}{c c} - 5 & 2 \\ 2 & - 6 \end{array} \right| = 2 6 > 0, | A | = - 8 0 <   0,
$$

根据定理9知  $f$  为负定

设  $f(x,y)$  是二元正定二次型，则  $f(x,y) = c$  （ $c > 0$  为常数）的图形是以原点为中心的椭圆.当把  $c$  看作任意常数时则是一族椭圆，这族椭圆随着  $c \to 0$  而收缩到原点.当  $f$  为三元正定二次型时， $f(x,y,z) = c$  （ $c > 0$ ）的图形是一族椭球

# 习题五

1. 设  $a = \begin{pmatrix} 1 \\ 0 \\ -2 \end{pmatrix}, b = \begin{pmatrix} -4 \\ 2 \\ 3 \end{pmatrix}, c$  与  $a$  正交，且  $b = \lambda a + c$  ，求  $\lambda$  和  $c$ .

2. 试把下列向量组施密特正交化，然后再单位化：

(1)  $(a_{1}, a_{2}, a_{3}) = \begin{pmatrix} 1 & 1 & 1 \\ 1 & 2 & 4 \\ 1 & 3 & 9 \end{pmatrix}$ ;

(2)  $(\pmb{a}_1, \pmb{a}_2, \pmb{a}_3) = \begin{pmatrix} 1 & 1 & -1 \\ 0 & -1 & 1 \\ -1 & 0 & 1 \\ 1 & 1 & 0 \end{pmatrix}$ .

3. 下列矩阵是不是正交矩阵？并说明理由：

(1)  $\left( \begin{array}{ccc}1 & -\frac{1}{2} & \frac{1}{3}\\ -\frac{1}{2} & 1 & \frac{1}{2}\\ \frac{1}{3} & \frac{1}{2} & -1 \end{array} \right);$

(2)  $\left( \begin{array}{rrr} \frac{1}{9} & -\frac{8}{9} & -\frac{4}{9} \\ -\frac{8}{9} & \frac{1}{9} & -\frac{4}{9} \\ -\frac{4}{9} & -\frac{4}{9} & \frac{7}{9} \end{array} \right)$ .

4.（1）设  $x$  为  $n$  维列向量，  $\pmb{x}^{\mathrm{T}}\pmb {x} = 1$  ，令  $H = E - 2xx^{\mathrm{T}}$  ，证明  $H$  是对称的正交矩阵；（2）设  $A$ $B$  都是正交矩阵，证明  $AB$  也是正交矩阵

5. 设  $a_1, a_2, a_3$  为两两正交的单位向量组， $b_1 = -\frac{1}{3} a_1 + \frac{2}{3} a_2 + \frac{2}{3} a_3, b_2 = \frac{2}{3} a_1 + \frac{2}{3} a_2 - \frac{1}{3} a_3, b_3 = -\frac{2}{3} a_1 + \frac{1}{3} a_2 - \frac{2}{3} a_3$ ，证明  $b_1, b_2, b_3$  也是两两正交的单位向量组。

6. 求下列矩阵的特征值和特征向量：

(1)  $\left( \begin{array}{rrr}2 & -1 & 2\\ 5 & -3 & 3\\ -1 & 0 & -2 \end{array} \right);$

(2)  $\left( \begin{array}{lll}1 & 2 & 3\\ 2 & 1 & 3\\ 3 & 3 & 6 \end{array} \right);$

(3)  $\left( \begin{array}{cccc}0 & 0 & 0 & 1\\ 0 & 0 & 1 & 0\\ 0 & 1 & 0 & 0\\ 1 & 0 & 0 & 0 \end{array} \right).$

7. 设  $A$  为  $n$  阶矩阵，证明  $A^{\mathrm{T}}$  与  $A$  的特征值相同

8. 设  $n$  阶矩阵  $A, B$  满足  $R(A) + R(B) < n$ , 证明  $A$  与  $B$  有公共的特征值和公共的特征向量.

9. 设  $A^2 - 3A + 2E = O$  ，证明  $A$  的特征值只能取1或2

10. 设  $A$  为正交矩阵，且  $|A| = -1$  ，证明  $\lambda = -1$  是  $A$  的特征值

11. 设  $\lambda \neq 0$  是  $m$  阶矩阵  $A_{m \times n} B_{n \times m}$  的特征值, 证明  $\lambda$  也是  $n$  阶矩阵  $BA$  的特征值.

12. 已知 3 阶矩阵  $\mathbf{A}$  的特征值为 1,2,3,求  ${\left| {A}^{3} - 5{A}^{2} + 7A\right| }_{1}$  .

13. 已知 3 阶矩阵  $A$  的特征值为 1,2,-3,求  $\left| A^{*} + 3A + 2E\right|$ .

14. 设  $A, B$  都是  $n$  阶矩阵，且  $A$  可逆，证明  $AB$  与  $BA$  相似

15.设矩阵  $A = \begin{pmatrix} 2 & 0 & 1\\ 3 & 1 & x\\ 4 & 0 & 5 \end{pmatrix}$  可相似对角化，求  $x$

16. 已知  $p = \begin{pmatrix} 1 \\ 1 \\ -1 \end{pmatrix}$  是矩阵  $A = \begin{pmatrix} 2 & -1 & 2 \\ 5 & a & 3 \\ -1 & b & -2 \end{pmatrix}$  的一个特征向量，

（1）求参数  $a, b$  及特征向量  $\pmb{p}$  所对应的特征值；

（2）问  $A$  能不能相似对角化？并说明理由

17.设  $A = \left( \begin{array}{rrr}1 & 4 & 2\\ 0 & -3 & 4\\ 0 & 4 & 3 \end{array} \right)$  ，求  $A^{100}$

18. 在某国，每年有比例为  $p$  的农村居民移居城镇，有比例为  $q$  的城镇居民移居农村。假设该国总人口数不变，且上述人口迁移的规律也不变。把  $n$  年后农村人口和城镇人口占总人口的比例依次记为  $x_{n}$  和  $y_{n}$ （ $x_{n} + y_{n} = 1$ ）。

（1）求关系式  $\binom{x_{n+1}}{y_{n+1}} = A\binom{x_n}{y_n}$  中的矩阵  $A$ ；

（2）设目前农村人口与城镇人口相等，即  $\binom{x_0}{y_0}=\binom{0.5}{0.5}$ ，求  $\binom{x_n}{y_n}$

19. 试求一个正交的相似变换矩阵，将下列对称矩阵化为对角矩阵：

(1)  $\left( \begin{array}{rrr}2 & -2 & 0\\ -2 & 1 & -2\\ 0 & -2 & 0 \end{array} \right);$

(2)  $\left( \begin{array}{rrr}2 & 2 & -2\\ 2 & 5 & -4\\ -2 & -4 & 5 \end{array} \right).$

20. 设矩阵  $A = \begin{pmatrix} 1 & -2 & -4 \\ -2 & x & -2 \\ -4 & -2 & 1 \end{pmatrix}$  与  $A = \begin{pmatrix} 5 & & \\ & -4 & \\ & & y \end{pmatrix}$  相似，求  $x, y$ ；并求一个正交矩阵  $P$ ，使  $P^{-1}AP = A$ .

21. 设3阶矩阵  $\mathbf{A}$  的特征值为  $\lambda_1 = 2, \lambda_2 = -2, \lambda_3 = 1$ ，对应的特征向量依次为

$$
p _ {1} = \left( \begin{array}{l} 0 \\ 1 \\ 1 \end{array} \right), p _ {2} = \left( \begin{array}{l} 1 \\ 1 \\ 1 \end{array} \right), p _ {3} = \left( \begin{array}{l} 1 \\ 1 \\ 0 \end{array} \right),
$$

求A.

22. 设3阶对称矩阵  $\mathbf{A}$  的特征值为  $\lambda_1 = 1, \lambda_2 = -1, \lambda_3 = 0$ ，对应  $\lambda_1, \lambda_2$  的特征向量依次为

$$
\boldsymbol {p} _ {1} = \left( \begin{array}{l} 1 \\ 2 \\ 2 \end{array} \right), \boldsymbol {p} _ {2} = \left( \begin{array}{l} 2 \\ 1 \\ - 2 \end{array} \right),
$$

求  $A$

23. 设 3 阶对称矩阵  $\mathbf{A}$  的特征值为  $\lambda_1 = 6, \lambda_2 = \lambda_3 = 3$ ，与特征值  $\lambda_1 = 6$  对应的特征向量为  $\pmb{p}_1 = (1, 1, 1)^{\mathrm{T}}$ ，求  $\mathbf{A}$ .

24. 设  $\mathbf{a} = (a_{1}, a_{2}, \dots, a_{n})^{\mathrm{T}}, a_{1} \neq 0, \mathbf{A} = \mathbf{a}\mathbf{a}^{\mathrm{T}}$ .

（1）证明  $\lambda = 0$  是  $A$  的  $n - 1$  重特征值；

（2）求  $A$  的非零特征值及  $n$  个线性无关的特征向量

25.（1）设  $A = \begin{pmatrix} 3 & -2 \\ -2 & 3 \end{pmatrix}$ ，求  $\varphi(A) = A^{10} - 5A^9$ ；

(2) 设  $A = \begin{pmatrix} 2 & 1 & 2 \\ 1 & 2 & 2 \\ 2 & 2 & 1 \end{pmatrix}$ , 求  $\varphi(A) = A^{10} - 6A^9 + 5A^8$ .

26. 用矩阵记号表示下列二次型：

(1)  $f = x^{2} + 4xy + 4y^{2} + 2xz + z^{2} + 4yz$ ;

(2)  $f = x^{2} + y^{2} - 7z^{2} - 2xy - 4xz - 4yz$ ;

(3)  $f = x_{1}^{2} + x_{2}^{2} + x_{3}^{2} - 2x_{1}x_{2} + 6x_{2}x_{3}.$

27. 写出下列二次型的矩阵：

(1)  $f(\boldsymbol{x}) = \boldsymbol{x}^{\mathrm{T}}\left( \begin{array}{ll}2 & 1\\ 3 & 1 \end{array} \right)\boldsymbol{x}$

(2)  $f(\pmb{x}) = \pmb{x}^{\mathrm{T}}\left( \begin{array}{lll}1 & 2 & 3\\ 4 & 5 & 6\\ 7 & 8 & 9 \end{array} \right)\pmb{x}.$

28. 求一个正交变换化下列二次型成标准形：

（1）  $f = 2x_{1}^{2} + 3x_{2}^{2} + 3x_{3}^{2} + 4x_{2}x_{3};$

(2)  $f = {x}_{1}^{2} + {x}_{3}^{2} + 2{x}_{1}{x}_{2} - 2{x}_{2}{x}_{3}.$

29. 求一个正交变换把二次曲面的方程

$$
3 x ^ {2} + 5 y ^ {2} + 5 z ^ {2} + 4 x y - 4 x z - 1 0 y z = 1
$$

化成标准方程

30. 证明：二次型  $f = x^{\mathrm{T}}Ax$  在  $\| x \| = 1$  时的最大值为矩阵  $A$  的最大特征值。

31. 用配方法化下列二次型成规范形，并写出所用变换的矩阵：

(1)  $f(x_{1},x_{2},x_{3}) = x_{1}^{2} + 3x_{2}^{2} + 5x_{3}^{2} + 2x_{1}x_{2} - 4x_{1}x_{3}$ ;

(2)  $f(x_{1},x_{2},x_{3}) = x_{1}^{2} + 2x_{3}^{2} + 2x_{1}x_{3} + 2x_{2}x_{3}$ ;

(3)  $f(x_{1},x_{2},x_{3}) = 2x_{1}^{2} + x_{2}^{2} + 4x_{3}^{2} + 2x_{1}x_{2} - 2x_{2}x_{3}$ .

32. 设  $f = x_{1}^{2} + x_{2}^{2} + 5x_{3}^{2} + 2ax_{1}x_{2} - 2x_{1}x_{3} + 4x_{2}x_{3}$  为正定二次型，求  $a$ .

33. 判定下列二次型的正定性：

（1）  $f = -2x_{1}^{2} - 6x_{2}^{2} - 4x_{3}^{2} + 2x_{1}x_{2} + 2x_{1}x_{3};$

(2)  $f = {x}_{1}^{2} + 3{x}_{2}^{2} + 9{x}_{3}^{2} - 2{x}_{1}{x}_{2} + 4{x}_{1}{x}_{3}.$

34. 证明对称矩阵  $\mathbf{A}$  为正定的充分必要条件是：存在可逆矩阵  $\mathbf{U}$ ，使  $\mathbf{A} = \mathbf{U}^{\mathrm{T}}\mathbf{U}$ ，即  $\mathbf{A}$  与单位矩阵  $\mathbf{E}$  合同。

# *第6章 线性空间与线性变换

向量空间又称线性空间，是线性代数中一个最基本的概念。在第四章中，我们把有序数组叫做向量，并介绍过向量空间的概念。在这一章中，我们要把这些概念推广，使向量及向量空间的概念更具一般性。当然，推广后的向量概念也就更加抽象化了。

# §1 线性空间的定义与性质

定义1 设  $V$  是一个非空集合， $\mathbb{R}$  为实数域。如果在  $V$  中定义了一个加法，即对于任意两个元素  $\alpha, \beta \in V$ ，总有惟一的一个元素  $\gamma \in V$  与之对应，称为  $\alpha$  与  $\beta$  的和，记作  $\gamma = \alpha + \beta$ ；在  $V$  中又定义了一个数与元素的乘法（简称数乘），即对于任一数  $\lambda \in \mathbb{R}$  与任一元素  $\alpha \in V$ ，总有惟一的一个元素  $\delta \in V$  与之对应，称为  $\lambda$  与  $\alpha$  的数量乘积，记作  $\delta = \lambda \alpha$ ，并且这两种运算满足以下八条运算规律（设  $\alpha, \beta, \gamma \in V, \lambda, \mu \in \mathbb{R}$ ）：

（i）  $\alpha +\beta = \beta +\alpha$

(ii)  $(\alpha + \beta) + \gamma = \alpha + (\beta + \gamma)$ ;

（iii）在  $V$  中存在零元素0，对任何  $\alpha \in V$  ，都有  $\alpha + 0 = \alpha$

（iv）对任何  $\alpha \in V$  ，都有  $\pmb{\alpha}$  的负元素  $\beta \in V$  ，使  $\alpha +\beta = 0$

（v）  $1\alpha = \alpha$

(vi)  $\lambda (\mu \alpha) = (\lambda \mu)\alpha$

(vii)  $(\lambda + \mu)\alpha = \lambda \alpha + \mu \alpha$ ;

(viii)  $\lambda (\alpha +\beta) = \lambda \alpha +\lambda \beta$

那么，  $V$  就称为（实数域  $\mathbb{R}$  上的）向量空间（或线性空间），  $V$  中的元素不论其本来的性质如何，统称为（实）向量

简言之，凡满足上述八条规律的加法及数乘运算，就称为线性运算；凡定义了线性运算的集合，就称向量空间，其中的元素就称为向量。

这八条规律中，规律（i）与（ii）是我们熟知的加法的交换律和结合律，而规律（iii）和（iv）则保证了加法有逆运算，即

若  $\alpha +\beta = \gamma ,\beta$  的负元素为  $\delta$  ，则  $\gamma +\delta = \alpha$

规律（vi）、（vii）、（viii）是数乘的结合律和分配律，而规律（v）则保证了非零数乘有逆运算，即

当  $\lambda \neq 0$  时，若  $\lambda \alpha = \beta$  ，则  $\frac{1}{\lambda} \beta = \alpha$

在第四章中，我们把有序数组称为向量，并对它定义了加法和数乘运算，容易验证这些运算满足上述八条规律。最后，把对于运算为封闭的有序数组的集合称为向量空间。显然，那些只是现在定义的特殊情形。比较起来，现在的定义有了很大的推广：

1. 向量不一定是有序数组；

2. 向量空间中的运算只要求满足上述八条运算规律，当然也就不一定是有序数组的加法及数乘运算。

下面举一些例子.

例1 次数不超过  $n$  的多项式的全体，记作  $P[x]_n$  ，即

$$
P [ x ] _ {n} = \left\{\boldsymbol {p} = a _ {n} x ^ {n} + a _ {n - 1} x ^ {n - 1} + \dots + a _ {1} x + a _ {0} \mid a _ {n}, \dots , a _ {1}, a _ {0} \in \mathbb {R} \right\},
$$

对于通常的多项式加法、数乘多项式的乘法构成向量空间. 这是因为: 通常的多项式加法、数乘多项式的乘法两种运算显然满足线性运算规律, 故只要验证  $P[x]_{n}$  对运算封闭:

$$
\left(a _ {n} x ^ {n} + \dots + a _ {1} x + a _ {0}\right) + \left(b _ {n} x ^ {n} + \dots + b _ {1} x + b _ {0}\right) = \left(a _ {n} + b _ {n}\right) x ^ {n} + \dots + \left(a _ {1} + b _ {1}\right) x + \left(a _ {0} + b _ {0}\right) \in P [ x ] _ {n},
$$

$$
\lambda \left(a _ {n} x ^ {n} + \dots + a _ {1} x + a _ {0}\right) = \left(\lambda a _ {n}\right) x ^ {n} + \dots + \left(\lambda a _ {1}\right) x + \left(\lambda a _ {0}\right) \in P [ x ] _ {n},
$$

所以  $P[x]_n$  是一个向量空间

例2  $n$  次多项式的全体

$$
Q [ x ] _ {n} = \left\{p = a _ {n} x ^ {n} + \dots + a _ {1} x + a _ {0} \mid a _ {n}, \dots , a _ {1}, a _ {0} \in \mathbb {R} \text {, 且} a _ {n} \neq 0 \right\}
$$

对于通常的多项式加法和乘数运算不构成向量空间.这是因为

$$
0 p = 0 x ^ {n} + \dots + 0 x + 0 \notin Q [ x ] _ {n},
$$

即  $Q[x]_n$  对运算不封闭

例3 正弦函数的集合

$$
S [ x ] = \left\{s = A \sin (x + B) \mid A, B \in \mathbb {R} \right\}
$$

对于通常的函数加法及数乘函数的乘法构成向量空间. 这是因为: 通常的函数加法及数乘运算显然满足线性运算规律, 故只要验证  $S[x]$  对运算封闭:

$$
\begin{array}{l} s _ {1} + s _ {2} = A _ {1} \sin (x + B _ {1}) + A _ {2} \sin (x + B _ {2}) \\ = \left(a _ {1} \cos x + b _ {1} \sin x\right) + \left(a _ {2} \cos x + b _ {2} \sin x\right) \\ = \left(a _ {1} + a _ {2}\right) \cos x + \left(b _ {1} + b _ {2}\right) \sin x = A \sin (x + B) \in S [ x ], \\ \lambda s _ {1} = \lambda A _ {1} \sin (x + B _ {1}) = (\lambda A _ {1}) \sin (x + B _ {1}) \in S [ x ], \\ \end{array}
$$

所以  $S[x]$  是一个向量空间

检验一个集合是否构成向量空间，当然不能只检验对运算的封闭性（如上面两例）。若所定义的加法和数乘运算不是通常的实数的加、乘运算，则就应仔

细检验是否满足八条线性运算规律

例4  $n$  个有序实数组成的数组的全体

$$
S ^ {n} = \left\{\boldsymbol {x} = \left(x _ {1}, x _ {2}, \dots , x _ {n}\right) ^ {\mathrm {T}} \mid x _ {1}, x _ {2}, \dots , x _ {n} \in \mathbb {R} \right\}
$$

对于通常的有序数组的加法及如下定义的乘法

$$
\lambda \circ (x _ {1}, \dots , x _ {n}) ^ {\mathrm {T}} = (0, \dots , 0) ^ {\mathrm {T}}
$$

不构成向量空间

可以验证  $S^n$  对运算封闭. 但因  $1 \circ x = 0$ , 不满足运算规律 (v), 即所定义的运算不是线性运算, 所以  $S^n$  不是向量空间.

比较  $S^n$  与  $\mathbb{R}^n$  ，作为集合它们是一样的，但由于在其中所定义的运算不同，以至  $\mathbb{R}^n$  构成向量空间而  $S^n$  不是向量空间.由此可见，向量空间的概念是集合与运算二者的结合.一般来说，同一个集合，若定义两种不同的线性运算，就构成不同的向量空间；若定义的运算不是线性运算，就不能构成向量空间.所以，所定义的线性运算是向量空间的本质，而其中的元素是什么并不重要.由此可以说，把向量空间叫做线性空间更为合适

为了对线性运算的理解更具有一般性，请看下例

例5 正实数的全体，记作  $\mathbb{R}^+$ ，在其中定义加法及数乘运算为

$$
a \oplus b = a b (a, b \in \mathbb {R} ^ {+}),
$$

$$
\lambda \circ a = a ^ {\lambda} \quad (\lambda \in \mathbb {R}, a \in \mathbb {R} ^ {+}),
$$

验证  $\mathbb{R}^{+}$  对上述加法与数乘运算构成线性空间

证实际上要验证十条：

对加法封闭：对任意的  $a, b \in \mathbb{R}^+$ ，有  $a \oplus b = ab \in \mathbb{R}^+$ ；

对数乘封闭：对任意的  $\lambda \in \mathbb{R}, a \in \mathbb{R}^+$ ，有  $\lambda \circ a = a^{\lambda} \in \mathbb{R}^{+}$

（i）  $a\oplus b = ab = ba = b\oplus a;$

(ii)  $(a\oplus b)\oplus c = (ab)\oplus c = (ab)c = a(bc) = a\oplus (b\oplus c)$

（iii）  $\mathbb{R}^+$  中存在零元素1，对任何  $a\in \mathbb{R}^+$  ，有  $a\oplus 1 = a\cdot 1 = a$

（iv）对任何  $a\in \mathbb{R}^+$  ，有负元素  $a^{-1}\in \mathbb{R}^{+}$  ，使  $a\oplus a^{-1} = aa^{-1} = 1$

（v）  $1\circ a = a^{1} = a$

（vi）  $\lambda \circ (\mu \circ a) = \lambda \circ a^{\mu} = (a^{\mu})^{\lambda} = a^{\lambda \mu} = (\lambda \mu)\circ a;$

(vii)  $(\lambda + \mu) \circ a = a^{\lambda + \mu} = a^{\lambda}a^{\mu} = a^{\lambda} \oplus a^{\mu} = \lambda \circ a \oplus \mu \circ a$ ;

(viii)  $\lambda \circ (a \oplus b) = \lambda \circ (ab) = (ab)^{\lambda} = a^{\lambda}b^{\lambda} = a^{\lambda} \oplus b^{\lambda} = \lambda \circ a \oplus \lambda \circ b,$

因此， $\mathbb{R}^+$  对于所定义的运算构成线性空间

下面讨论线性空间的性质

# 1. 零向量是惟一的

证设0,0是线性空间V中的两个零向量，即对任何α∈V,有α+0=α,

$\alpha + 0_{2} = \alpha$  于是特别有

$$
\mathbf {0} _ {2} + \mathbf {0} _ {1} = \mathbf {0} _ {2}, \mathbf {0} _ {1} + \mathbf {0} _ {2} = \mathbf {0} _ {1},
$$

所以

$$
\mathbf {0} _ {1} = \mathbf {0} _ {1} + \mathbf {0} _ {2} = \mathbf {0} _ {2} + \mathbf {0} _ {1} = \mathbf {0} _ {2}.
$$

证毕

2. 任一向量的负向量是惟一的， $\alpha$  的负向量记作  $-\alpha$

证设  $\beta ,\gamma$  是  $\pmb{\alpha}$  的负向量，即  $\alpha +\beta = 0,\alpha +\gamma = 0.$  于是

$$
\boldsymbol {\beta} = \boldsymbol {\beta} + \mathbf {0} = \boldsymbol {\beta} + (\alpha + \gamma) = (\alpha + \beta) + \gamma = 0 + \gamma = \gamma .
$$

证毕

3.  $0\alpha = 0,(-1)\alpha = -\alpha ,\lambda 0 = 0.$

证  $\alpha + 0\alpha = 1\alpha + 0\alpha = (1 + 0)\alpha = 1\alpha = \alpha$ ，所以  $0\alpha = 0$

$$
\alpha + (- 1) \alpha = 1 \alpha + (- 1) \alpha = [ 1 + (- 1) ] \alpha = 0 \alpha = 0,
$$

所以

$$
(- 1) \alpha = - \alpha ;
$$

$$
\lambda \mathbf {0} = \lambda [ \alpha + (- 1) \alpha ] = \lambda \alpha + (- \lambda) \alpha = [ \lambda + (- \lambda) ] \alpha = 0 \alpha = 0.
$$

证毕

4. 如果  $\lambda \alpha = 0$ ，则  $\lambda = 0$  或  $\alpha = 0$ .

证 若  $\lambda \neq 0$  ，在  $\lambda \alpha = 0$  两边乘  $\frac{1}{\lambda}$  得

$$
\frac {1}{\lambda} (\lambda \alpha) = \frac {1}{\lambda} \mathbf {0} = \mathbf {0},
$$

而

$$
\frac {1}{\lambda} (\lambda \alpha) = \left(\frac {1}{\lambda} \lambda\right) \alpha = 1 \alpha = \alpha ,
$$

所以

$$
\alpha = 0.
$$

证毕

在第四章中，我们提出过子空间的定义，今稍作修正

定义2 设  $V$  是一个线性空间,  $L$  是  $V$  的一个非空子集, 如果  $L$  对于  $V$  中所定义的加法和数乘两种运算也构成一个线性空间, 则称  $L$  为  $V$  的子空间.

一个非空子集要满足什么条件才构成子空间？因  $L$  是  $V$  的一部分， $V$  中的运算对于  $L$  而言，规律（i）、（ii）、（v）、（vi）、（vii）、（viii）显然是满足的，因此只要  $L$  对运算封闭且满足规律（iii）、（iv）即可。但由线性空间的性质知，若  $L$  对运算封闭，则即能满足规律（iii）、（iv）。因此我们有

定理1 线性空间  $V$  的非空子集  $L$  构成子空间的充分必要条件是： $L$  对于  $V$  中的线性运算封闭.

# § 2 维数、基与坐标

在第四章中，我们用线性运算来讨论  $n$  维数组向量之间的关系，介绍了一些重要概念，如线性组合、线性相关与线性无关等等。这些概念以及有关的性质只涉及线性运算，因此，对于一般的线性空间中的向量仍然适用。以后我们将直接引用这些概念和性质。

在第四章中我们已经提出了基与维数的概念，这当然也适用于一般的线性空间.这是线性空间的主要特性，特再叙述如下.

定义3 在线性空间  $V$  中，如果存在  $n$  个向量  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  ，满足：

（i）  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  线性无关；

（ii）  $V$  中任一向量  $\alpha$  总可由  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  线性表示，

那么， $\alpha_{1}, \alpha_{2}, \dots, \alpha_{n}$  就称为线性空间  $V$  的一个基， $n$  称为线性空间  $V$  的维数。只含一个零向量的线性空间没有基，规定它的维数为0。

维数为  $n$  的线性空间称为  $n$  维线性空间，记作  $V_{n}$

这里要指出：线性空间的维数可以是无穷.对于无穷维的线性空间，本书不作讨论.

对于  $n$  维线性空间  $V_{n}$  ，若知  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  为  $V_{n}$  的一个基，则  $V_{n}$  可表示为

$$
V _ {n} = \left\{\alpha = x _ {1} \alpha_ {1} + x _ {2} \alpha_ {2} + \dots + x _ {n} \alpha_ {n} \mid x _ {1}, x _ {2}, \dots , x _ {n} \in \mathbb {R} \right\},
$$

即  $V_{n}$  是基所生成的线性空间，这就较清楚地显示出线性空间  $V_{n}$  的构造

若  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  为  $V_{n}$  的一个基，则对任何  $\alpha \in V_{n}$ ，都有惟一的一组有序数  $x_{1},x_{2},\dots ,x_{n}$ ，使

$$
\alpha = x _ {1} \alpha_ {1} + x _ {2} \alpha_ {2} + \dots + x _ {n} \alpha_ {n};
$$

反之，任给一组有序数  $x_{1}, x_{2}, \dots, x_{n}$ ，总有惟一的向量

$$
\boldsymbol {\alpha} = x _ {1} \boldsymbol {\alpha} _ {1} + x _ {2} \boldsymbol {\alpha} _ {2} + \dots + x _ {n} \boldsymbol {\alpha} _ {n} \in V _ {n}.
$$

这样  $V_{n}$  的向量  $\pmb{\alpha}$  与有序数组  $(x_{1},x_{2},\dots ,x_{n})^{\mathrm{T}}$  之间存在着一一对应的关系，因此可以用这组有序数来表示向量  $\pmb{\alpha}$ . 于是我们有

定义4设  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  是线性空间  $V_{n}$  的一个基.对于任一向量  $\alpha \in V_{n}$  ，总有且仅有一组有序数  $x_{1},x_{2},\dots ,x_{n}$  使

$$
\boldsymbol {\alpha} = x _ {1} \boldsymbol {\alpha} + x _ {2} \boldsymbol {\alpha} _ {2} + \dots + x _ {n} \boldsymbol {\alpha} _ {n},
$$

$x_{1}, x_{2}, \cdots, x_{n}$  这组有序数就称为向量  $\alpha$  在  $\alpha_{1}, \alpha_{2}, \cdots, \alpha_{n}$  这个基中的坐标，并记作

$$
\boldsymbol {\alpha} = \left(x _ {1}, x _ {2}, \dots , x _ {n}\right) ^ {\mathrm {T}}.
$$

例6 在线性空间  $P[x]_4$  中， $p_1 = 1, p_2 = x, p_3 = x^2, p_4 = x^3, p_5 = x^4$  就是它的一

个基.任一不超过4次的多项式

$$
p = a _ {4} x ^ {4} + a _ {3} x ^ {3} + a _ {2} x ^ {2} + a _ {1} x + a _ {0}
$$

都可表示为

$$
\boldsymbol {p} = a _ {0} \boldsymbol {p} _ {1} + a _ {1} \boldsymbol {p} _ {2} + a _ {2} \boldsymbol {p} _ {3} + a _ {3} \boldsymbol {p} _ {4} + a _ {4} \boldsymbol {p} _ {5},
$$

因此  $\pmb{p}$  在这个基中的坐标为  $(a_0, a_1, a_2, a_3, a_4)^{\mathrm{T}}$ .

若另取一个基  $q_{1} = 1, q_{2} = 1 + x, q_{3} = 2x^{2}, q_{4} = x^{3}, q_{5} = x^{4}$ ，则

$$
\begin{array}{l} \boldsymbol {p} = a _ {0} + a _ {1} x + a _ {2} x ^ {2} + a _ {3} x ^ {3} + a _ {4} x ^ {4} \\ = \left(a _ {0} - a _ {1}\right) + a _ {1} (1 + x) + \frac {a _ {2}}{2} 2 x ^ {2} + a _ {3} x ^ {3} + a _ {4} x ^ {4} \\ = \left(a _ {0} - a _ {1}\right) q _ {1} + a _ {1} q _ {2} + \frac {1}{2} a _ {2} q _ {3} + a _ {3} q _ {4} + a _ {4} q _ {5}, \\ \end{array}
$$

因此  $p$  在这个基中的坐标为  $\left(a_0 - a_1, a_1, \frac{1}{2} a_2, a_3, a_4\right)^{\mathrm{T}}$ .

建立了坐标以后，就把抽象的向量  $\alpha$  与具体的数组向量  $(x_{1}, x_{2}, \dots, x_{n})^{\mathrm{T}}$  联系起来了，并且还可把  $V_{n}$  中抽象的线性运算与  $\mathbb{R}^{n}$  中数组向量的线性运算联系起来.

设  $\alpha, \beta \in V_{n}$ , 有  $\alpha = x_{1} \alpha_{1} + \dots + x_{n} \alpha_{n}, \beta = y_{1} \alpha_{1} + \dots + y_{n} \alpha_{n}$ , 于是

$$
\boldsymbol {\alpha} + \boldsymbol {\beta} = \left(x _ {1} + y _ {1}\right) \boldsymbol {\alpha} _ {1} + \dots + \left(x _ {n} + y _ {n}\right) \boldsymbol {\alpha} _ {n},
$$

$$
\lambda \boldsymbol {\alpha} = (\lambda x _ {1}) \boldsymbol {\alpha} _ {1} + \dots + (\lambda x _ {n}) \boldsymbol {\alpha} _ {n},
$$

即  $\alpha +\beta$  的坐标是

$$
\left(x _ {1} + y _ {1}, \dots , x _ {n} + y _ {n}\right) ^ {\mathrm {T}} = \left(x _ {1}, \dots , x _ {n}\right) ^ {\mathrm {T}} + \left(y _ {1}, \dots , y _ {n}\right) ^ {\mathrm {T}},
$$

$\lambda \alpha$  的坐标是

$$
\left(\lambda x _ {1}, \dots , \lambda x _ {n}\right) ^ {\mathrm {T}} = \lambda \left(x _ {1}, \dots , x _ {n}\right) ^ {\mathrm {T}}.
$$

总之，设在  $n$  维线性空间  $V_{n}$  中取定一个基  $\alpha_{1},\dots ,\alpha_{n}$  ，则  $V_{n}$  中的向量  $\pmb{\alpha}$  与 $\mathbb{R}^n$  中  $n$  维数组向量空间的向量  $(x_{1},\dots ,x_{n})^{\mathrm{T}}$  之间就有一个一一对应的关系，且这个对应关系具有下述性质：

设  $\pmb{\alpha} \leftrightarrow (x_1, \dots, x_n)^{\mathrm{T}}, \pmb{\beta} \leftrightarrow (y_1, \dots, y_n)^{\mathrm{T}}$ ，则

(i)  $\pmb{\alpha} + \pmb{\beta} \longleftrightarrow (x_1, \dots, x_n)^{\mathrm{T}} + (y_1, \dots, y_n)^{\mathrm{T}}$ ;

（ii）  $\lambda \pmb {\alpha}\leftrightarrow \lambda (x_1,\dots ,x_n)^{\mathrm{T}}.$

也就是说，这个对应关系保持线性组合的对应.因此，我们可以说  $V_{n}$  与  $\mathbb{R}^n$  有相同的结构，我们称  $V_{n}$  与  $\mathbb{R}^n$  同构

一般地，设  $V$  与  $U$  是两个线性空间，如果在它们的向量之间有一一对应关系，且这个对应关系保持线性组合的对应，那么就说线性空间  $V$  与  $U$  同构

显然，任何  $n$  维线性空间都与  $\mathbb{R}^n$  同构，即维数相等的线性空间都同构.从而

可知线性空间的结构完全被它的维数所决定

同构的概念除向量一一对应外，主要是保持线性运算的对应关系.因此，  $V_{n}$  中的抽象的线性运算就可转化为  $\mathbb{R}^n$  中的线性运算，并且  $\mathbb{R}^n$  中凡是只涉及线性运算的性质就都适用于  $V_{n}$  .但  $\mathbb{R}^n$  中超出线性运算的性质，在  $V_{n}$  中就不一定具备，例如  $\mathbb{R}^n$  中的内积概念在  $V_{n}$  中就不一定有意义.

# § 3 基变换与坐标变换

由例6可见，同一向量在不同的基中有不同的坐标，那么，不同的基与不同的坐标之间有怎样的关系呢？

设  $\alpha_{1},\dots ,\alpha_{n}$  及  $\beta_{1},\dots ,\beta_{n}$  是线性空间  $V_{n}$  中的两个基，

$$
\left\{ \begin{array}{l} \boldsymbol {\beta} _ {1} = p _ {1 1} \boldsymbol {\alpha} _ {1} + p _ {2 1} \boldsymbol {\alpha} _ {2} + \dots + p _ {n 1} \boldsymbol {\alpha} _ {n}, \\ \boldsymbol {\beta} _ {2} = p _ {1 2} \boldsymbol {\alpha} _ {1} + p _ {2 2} \boldsymbol {\alpha} _ {2} + \dots + p _ {n 2} \boldsymbol {\alpha} _ {n}, \\ \dots \dots \dots \dots \\ \boldsymbol {\beta} _ {n} = p _ {1 n} \boldsymbol {\alpha} _ {1} + p _ {2 n} \boldsymbol {\alpha} _ {2} + \dots + p _ {n n} \boldsymbol {\alpha} _ {n}, \end{array} \right. \tag {1}
$$

把  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  这  $n$  个有序向量记作  $(\alpha_{1},\alpha_{2},\dots ,\alpha_{n})$  ，记  $n$  阶矩阵  $P = (p_{ij})$  ，利用向量和矩阵的形式，(1)式可表示为

$$
\left(\boldsymbol {\beta} _ {1}, \boldsymbol {\beta} _ {2}, \dots , \boldsymbol {\beta} _ {n}\right) = \left(\alpha_ {1}, \alpha_ {2}, \dots , \alpha_ {n}\right) P. \tag {2}
$$

（1）式或（2）式称为基变换公式，矩阵  $P$  称为由基  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  到基  $\beta_{1}$ $\pmb {\beta}_2,\dots ,\pmb {\beta}_n$  的过渡矩阵.由于  $\beta_{1},\beta_{2},\dots ,\beta_{n}$  线性无关，故过渡矩阵  $P$  可逆

定理2设  $V_{n}$  中的向量  $\pmb{\alpha}$  在基  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  中的坐标为  $(x_{1},x_{2},\dots ,x_{n})^{\mathrm{T}}$  在基  $\beta_{1},\beta_{2},\dots ,\beta_{n}$  中的坐标为  $(x_1',x_2',\dots ,x_n')^{\mathrm{T}}$  若两个基满足关系式（2），则有坐标变换公式

$$
\left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right) = P \left( \begin{array}{c} x _ {1} ^ {\prime} \\ x _ {2} ^ {\prime} \\ \vdots \\ x _ {n} ^ {\prime} \end{array} \right), \quad \text {或} \quad \left( \begin{array}{c} x _ {1} ^ {\prime} \\ x _ {2} ^ {\prime} \\ \vdots \\ x _ {n} ^ {\prime} \end{array} \right) = P ^ {- 1} \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right). \tag {3}
$$

证因

$$
\left(\alpha_ {1}, \alpha_ {2}, \dots , \alpha_ {n}\right) \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right) = \alpha = \left(\beta_ {1}, \beta_ {2}, \dots , \beta_ {n}\right) \left( \begin{array}{c} x _ {1} ^ {\prime} \\ x _ {2} ^ {\prime} \\ \vdots \\ x _ {n} ^ {\prime} \end{array} \right)
$$

$$
= \left(\alpha_ {1}, \alpha_ {2}, \dots , \alpha_ {n}\right) P \left( \begin{array}{c} x _ {1} ^ {\prime} \\ x _ {2} ^ {\prime} \\ \vdots \\ x _ {n} ^ {\prime} \end{array} \right),
$$

由于  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  线性无关，故即有关系式（3）

证毕

这个定理的逆命题也成立. 即若任一向量的两种坐标满足坐标变换公式 (3), 则两个基满足基变换公式 (2).

例7 在  $P[x]_3$  中取两个基

$$
\alpha_ {1} = x ^ {3} + 2 x ^ {2} - x, \quad \alpha_ {2} = x ^ {3} - x ^ {2} + x + 1, \quad \alpha_ {3} = - x ^ {3} + 2 x ^ {2} + x + 1, \quad \alpha_ {4} = - x ^ {3} - x ^ {2} + 1
$$

及

$$
\boldsymbol {\beta} _ {1} = 2 x ^ {3} + x ^ {2} + 1, \quad \boldsymbol {\beta} _ {2} = x ^ {2} + 2 x + 2, \quad \boldsymbol {\beta} _ {3} = - 2 x ^ {3} + x ^ {2} + x + 2, \quad \boldsymbol {\beta} _ {4} = x ^ {3} + 3 x ^ {2} + x + 2.
$$

求坐标变换公式

解将  $\beta_{1},\beta_{2},\beta_{3},\beta_{4}$  用  $\alpha_{1},\alpha_{2},\alpha_{3},\alpha_{4}$  表示.由

$$
\left(\alpha_ {1}, \alpha_ {2}, \alpha_ {3}, \alpha_ {4}\right) = \left(x ^ {3}, x ^ {2}, x, 1\right) A,
$$

$$
\left(\boldsymbol {\beta} _ {1}, \boldsymbol {\beta} _ {2}, \boldsymbol {\beta} _ {3}, \boldsymbol {\beta} _ {4}\right) = \left(x ^ {3}, x ^ {2}, x, 1\right) \boldsymbol {B},
$$

其中

$$
\boldsymbol {A} = \left( \begin{array}{r r r r} 1 & 1 & - 1 & - 1 \\ 2 & - 1 & 2 & - 1 \\ - 1 & 1 & 1 & 0 \\ 0 & 1 & 1 & 1 \end{array} \right), \boldsymbol {B} = \left( \begin{array}{r r r r} 2 & 0 & - 2 & 1 \\ 1 & 1 & 1 & 3 \\ 0 & 2 & 1 & 1 \\ 1 & 2 & 2 & 2 \end{array} \right),
$$

得

$$
\left(\beta_ {1}, \beta_ {2}, \beta_ {3}, \beta_ {4}\right) = \left(\alpha_ {1}, \alpha_ {2}, \alpha_ {3}, \alpha_ {4}\right) A ^ {- 1} B,
$$

故坐标变换公式为

$$
\left( \begin{array}{l} x _ {1} ^ {\prime} \\ x _ {2} ^ {\prime} \\ x _ {3} ^ {\prime} \\ x _ {4} ^ {\prime} \end{array} \right) = B ^ {- 1} A \left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \\ x _ {4} \end{array} \right).
$$

用矩阵的初等行变换求  $B^{-1}A$  ：把矩阵  $(B,A)$  中的  $B$  变成  $E$  ，则  $A$  即变成 $B^{-1}A.$  计算如下：

$$
(\boldsymbol {B}, \boldsymbol {A}) = \left( \begin{array}{l l l l l l l l} 2 & 0 & - 2 & 1 & 1 & 1 & - 1 & - 1 \\ 1 & 1 & 1 & 3 & 2 & - 1 & 2 & - 1 \\ 0 & 2 & 1 & 1 & - 1 & 1 & 1 & 0 \\ 1 & 2 & 2 & 2 & 0 & 1 & 1 & 1 \end{array} \right)
$$

$$
\begin{array}{l} \underbrace {r _ {1} - 2 r _ {2}} _ {r _ {4} - r _ {2}} \left( \begin{array}{c c c c c c c c} 0 & - 2 & - 4 & - 5 & - 3 & 3 & - 5 & 1 \\ 1 & 1 & 1 & 3 & 2 & - 1 & 2 & - 1 \\ 0 & 2 & 1 & 1 & - 1 & 1 & 1 & 0 \\ 0 & 1 & 1 & - 1 & - 2 & 2 & - 1 & 2 \end{array} \right) \\ \overbrace {r _ {3} - 2 r _ {4}} ^ {r _ {1} + 2 r _ {4}} \left( \begin{array}{c c c c c c c c c} 0 & 0 & - 2 & - 7 & - 7 & 7 & - 7 & 5 \\ 1 & 0 & 0 & 4 & 4 & - 3 & 3 & - 3 \\ 0 & 0 & - 1 & 3 & 3 & - 3 & 3 & - 4 \\ 0 & 1 & 1 & - 1 & - 2 & 2 & - 1 & 2 \end{array} \right) \\ \underbrace {r _ {1} - 2 r _ {3}} _ {r _ {4} + r _ {3}} \left( \begin{array}{c c c c c c c c c} 0 & 0 & 0 & - 1 3 & - 1 3 & 1 3 & - 1 3 & 1 3 \\ 1 & 0 & 0 & 4 & 4 & - 3 & 3 & - 3 \\ 0 & 0 & - 1 & 3 & 3 & - 3 & 3 & - 4 \\ 0 & 1 & 0 & 2 & 1 & - 1 & 2 & - 2 \end{array} \right) \\ \underbrace {\left( \begin{array}{l l l l l l l l} 0 & 0 & 0 & 1 & 1 & - 1 & 1 & - 1 \\ 1 & 0 & 0 & 0 & 0 & 1 & - 1 & 1 \\ 0 & 0 & - 1 & 0 & 0 & 0 & 0 & - 1 \\ 0 & 1 & 0 & 0 & - 1 & 1 & 0 & 0 \end{array} \right)} \\ \underbrace {r _ {1} \leftrightarrow r _ {2}} _ {r _ {3} \div (- 1)} \left( \begin{array}{c c c c c c c c} 1 & 0 & 0 & 0 & 0 & 1 & - 1 & 1 \\ 0 & 1 & 0 & 0 & - 1 & 1 & 0 & 0 \\ 0 & 0 & 1 & 0 & 0 & 0 & 0 & 1 \\ 0 & 0 & 0 & 1 & 1 & - 1 & 1 & - 1 \end{array} \right), \\ \end{array}
$$

于是坐标变换公式为

$$
\left( \begin{array}{l} x _ {1} ^ {\prime} \\ x _ {2} ^ {\prime} \\ x _ {3} ^ {\prime} \\ x _ {4} ^ {\prime} \end{array} \right) = \left( \begin{array}{r r r r} 0 & 1 & - 1 & 1 \\ - 1 & 1 & 0 & 0 \\ 0 & 0 & 0 & 1 \\ 1 & - 1 & 1 & - 1 \end{array} \right) \left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \\ x _ {4} \end{array} \right).
$$

# §4 线性变换

定义5 设有两个非空集合  $A, B$ ，如果对于  $A$  中任一元素  $\alpha$ ，按照一定的规则，总有  $B$  中一个确定的元素  $\beta$  和它对应，那么，这个对应规则称为从集合  $A$  到

集合  $B$  的映射. 我们常用字母表示一个映射, 譬如把上述映射记作  $T$ , 并记

$$
\beta = T (\alpha) \qquad \text {或} \qquad \beta = T \alpha   (  \alpha \in A  )  . \tag {4}
$$

设  $\alpha_{1} \in A, T(\alpha_{1}) = \beta_{1}$ , 就说映射  $T$  把元素  $\alpha_{1}$  变为  $\beta_{1}, \beta_{1}$  称为  $\alpha_{1}$  在映射  $T$  下的像,  $\alpha_{1}$  称为  $\beta_{1}$  在映射  $T$  下的原像.  $A$  称为映射  $T$  的定义域, 像的全体所构成的集合称为像集, 记作  $T(A)$ , 即

$$
T (A) = \left\{\beta = T (\alpha) \mid \alpha \in A \right\},
$$

显然  $T(A)\subseteq B$

映射的概念是函数概念的推广.例如，设二元函数  $z = f(x,y)$  的定义域为平面区域  $G$  ，函数值域为  $Z$  ，那么，函数关系  $f$  就是一个从定义域  $G$  到实数域  $\mathbb{R}$  的映射；函数值  $f(x_0,y_0) = z_0$  就是元素  $(x_0,y_0)$  的像，  $(x_0,y_0)$  就是  $z_{0}$  的原像；  $Z$  就是像集.

定义6 设  $V_{n}, U_{m}$  分别是  $n$  维和  $m$  维线性空间,  $T$  是一个从  $V_{n}$  到  $U_{m}$  的映射, 如果映射  $T$  满足:

（i）任给  $\alpha_{1},\alpha_{2}\in V_{n}$  （从而  $\pmb {\alpha}_1 + \pmb {\alpha}_2\in V_n$  ），有

$$
T \left(\boldsymbol {\alpha} _ {1} + \boldsymbol {\alpha} _ {2}\right) = T \left(\boldsymbol {\alpha} _ {1}\right) + T \left(\boldsymbol {\alpha} _ {2}\right);
$$

（ii）任给  $\alpha \in V_{n},\lambda \in \mathbb{R}$  （从而  $\lambda \pmb {\alpha}\in V_n$  ），有

$$
T (\lambda \alpha) = \lambda T (\alpha),
$$

那么，  $T$  就称为从  $V_{n}$  到  $U_{m}$  的线性映射，或称为线性变换

简言之，线性映射就是保持线性组合的对应的映射

例如，关系式

$$
\left( \begin{array}{c} y _ {1} \\ y _ {2} \\ \vdots \\ y _ {m} \end{array} \right) = \left( \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {m 1} & a _ {m 2} & \dots & a _ {m n} \end{array} \right) \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right)
$$

就确定了一个从  $\mathbb{R}^n$  到  $\mathbb{R}^m$  的映射，并且是个线性映射（参看后面的例10）.

特别，在定义6中，如果  $U_{m} = V_{n}$ ，那么  $T$  是一个从线性空间  $V_{n}$  到其自身的线性映射，称为线性空间  $V_{n}$  中的线性变换.

下面我们只讨论线性空间  $V_{n}$  中的线性变换

例8 在线性空间  $P[x]_3$  中，

（1）微分运算D是一个线性变换.这是因为任取

$p = a_{3}x^{3} + a_{2}x^{2} + a_{1}x + a_{0}\in P[x]_{3}$  ，则  $\mathrm{D}\pmb {p} = 3a_3x^2 +2a_2x + a_1$

$q = b_{3}x^{3} + b_{2}x^{2} + b_{1}x + b_{0}\in P[x]_{3}$  ，则  $\mathrm{D}\pmb {q} = 3b_3x^2 +2b_2x + b_1$

从而有

$$
\mathrm {D} (\boldsymbol {p} + \boldsymbol {q}) = \mathrm {D} \left[ \left(a _ {3} + b _ {3}\right) x ^ {3} + \left(a _ {2} + b _ {2}\right) x ^ {2} + \left(a _ {1} + b _ {1}\right) x + \left(a _ {0} + b _ {0}\right) \right]
$$

$$
\begin{array}{l} = 3 \left(a _ {3} + b _ {3}\right) x ^ {2} + 2 \left(a _ {2} + b _ {2}\right) x + \left(a _ {1} + b _ {1}\right) \\ = \left(3 a _ {3} x ^ {2} + 2 a _ {2} x + a _ {1}\right) + \left(3 b _ {3} x ^ {2} + 2 b _ {2} x + b _ {1}\right) \\ = \mathrm {D} p + \mathrm {D} q; \\ \mathrm {D} (\lambda p) = \mathrm {D} (\lambda a _ {3} x ^ {3} + \lambda a _ {2} x ^ {2} + \lambda a _ {1} x + \lambda a _ {0}) \\ = \lambda \left(3 a _ {3} x ^ {2} + 2 a _ {2} x + a _ {1}\right) = \lambda D p. \\ \end{array}
$$

（2）如果  $T(\pmb {p}) = a_0$  ，那么  $T$  也是一个线性变换.这是因为

$$
\begin{array}{l} T (\boldsymbol {p} + \boldsymbol {q}) = a _ {0} + b _ {0} = T (\boldsymbol {p}) + T (\boldsymbol {q}); \\ T (\lambda p) = \lambda a _ {0} = \lambda T (p). \\ \end{array}
$$

（3）如果  $T_{1}(\pmb {p}) = 1$  ，那么  $T_{1}$  是个变换，但不是线性变换.这是因为  $T_{1}(p + q) = 1$  ，而  $T_{1}(p) + T_{1}(q) = 1 + 1 = 2$  ，故

$$
T _ {1} (\boldsymbol {p} + \boldsymbol {q}) \neq T _ {1} (\boldsymbol {p}) + T _ {1} (\boldsymbol {q}).
$$

例9 由关系式

$$
T \binom {x} {y} = \left( \begin{array}{c c} \cos \varphi & - \sin \varphi \\ \sin \varphi & \cos \varphi \end{array} \right) \binom {x} {y}
$$

确定  $xOy$  平面上的一个变换  $T$  ，说明变换  $T$  的几何意义（参看第2章图2.3）

解 记  $\left\{ \begin{array}{l} x = r \cos \theta, \\ y = r \sin \theta, \end{array} \right.$  于是

$$
\begin{array}{l} T \binom {x} {y} = \binom {x \cos \varphi - y \sin \varphi} {x \sin \varphi + y \cos \varphi} = \binom {r \cos \theta \cos \varphi - r \sin \theta \sin \varphi} {r \cos \theta \sin \varphi + r \sin \theta \cos \varphi} \\ = \left( \begin{array}{l} r \cos (\theta + \varphi) \\ r \sin (\theta + \varphi) \end{array} \right), \\ \end{array}
$$

这表示变换  $T$  把任一向量按逆时针方向旋转  $\varphi$  角（由例10可知这个变换是一个线性变换）.

线性变换具有下述基本性质：

（i）  $T\mathbf{0} = \mathbf{0},T(-\alpha) = -T\alpha .$

（ii）若  $\pmb {\beta} = k_{1}\pmb{\alpha}_{1} + k_{2}\pmb{\alpha}_{2} + \dots +k_{m}\pmb{\alpha}_{m}$  ，则

$$
T \boldsymbol {\beta} = k _ {1} T \boldsymbol {\alpha} _ {1} + k _ {2} T \boldsymbol {\alpha} _ {2} + \dots + k _ {m} T \boldsymbol {\alpha} _ {m}.
$$

（iii）若  $\alpha_{1},\alpha_{2},\dots ,\alpha_{m}$  线性相关，则  $T\alpha_{1},T\alpha_{2},\dots ,T\alpha_{m}$  亦线性相关

这些性质请读者证明之.注意性质（iii）的逆命题是不成立的，即当  $\alpha_{1},\alpha_{2},\dots ,\alpha_{m}$  线性无关时，  $T\alpha_{1},T\alpha_{2},\dots ,T\alpha_{m}$  不一定线性无关

（iv）线性变换  $T$  的像集  $T(V_{n})$  是一个线性空间，称为线性变换  $T$  的像空间.

证设  $\beta_{1},\beta_{2}\in T(V_{n})$  ，则有  $\alpha_{1},\alpha_{2}\in V_{n}$  ，使  $T\alpha_{1} = \beta_{1},T\alpha_{2} = \beta_{2}$  ，从而

$$
\pmb {\beta} _ {1} + \pmb {\beta} _ {2} = T \pmb {\alpha} _ {1} + T \pmb {\alpha} _ {2} = T (\pmb {\alpha} _ {1} + \pmb {\alpha} _ {2}) \in T (V _ {n}) (\text {因} \pmb {\alpha} _ {1} + \pmb {\alpha} _ {2} \in V _ {n}),
$$

$$
\lambda \boldsymbol {\beta} _ {1} = \lambda T \boldsymbol {\alpha} _ {1} = T (\lambda \boldsymbol {\alpha} _ {1}) \in T (V _ {n}) (\text {因} \lambda \boldsymbol {\alpha} _ {1} \in V _ {n}),
$$

由上述证明知它对  $V_{n}$  中的线性运算封闭，故它是一个线性空间. 证毕

（v）使  $T\alpha = 0$  的  $\alpha$  的全体

$$
N _ {T} = \left\{\alpha \mid \alpha \in V _ {n}, T \alpha = 0 \right\}
$$

也是一个线性空间.  $N_{T}$  称为线性变换  $T$  的核

证  $N_{T}\subseteq V_{n}$  ，且

若  $\alpha_{1},\alpha_{2}\in N_{T}$  ，即  $T\pmb {\alpha}_1 = \mathbf{0},T\pmb {\alpha}_2 = \mathbf{0}$  ，则  $T(\pmb {\alpha}_1 + \pmb {\alpha}_2) = T\pmb {\alpha}_1 + T\pmb {\alpha}_2 = \pmb {0}$  ，所以  $\alpha_{1}+$ $\pmb{\alpha}_{2}\in N_{T}$

若  $\pmb{\alpha}_{1} \in N_{T}, \lambda \in \mathbb{R}$ , 则  $T(\lambda \pmb{\alpha}_{1}) = \lambda T \pmb{\alpha}_{1} = \lambda \pmb{0} = \pmb{0}$ , 所以  $\lambda \pmb{\alpha}_{1} \in N_{T}$ , 以上表明  $N_{T}$  对  $V_{n}$  中的线性运算封闭, 所以  $N_{T}$  是一个线性空间. 证毕

例10 设有  $n$  阶矩阵

$$
\boldsymbol {A} = \left( \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right) = (\alpha_ {1}, \alpha_ {2}, \dots , \alpha_ {n}),
$$

其中

$$
\boldsymbol {\alpha} _ {i} = \left( \begin{array}{c} a _ {1 i} \\ a _ {2 i} \\ \vdots \\ a _ {n i} \end{array} \right),
$$

定义  $\mathbb{R}^n$  中的变换  $y = T(x)$  为

$$
T (\boldsymbol {x}) = A \boldsymbol {x} \left(\boldsymbol {x} \in \mathbb {R} ^ {n}\right),
$$

则  $T$  为线性变换.这是因为

设  $a, b \in \mathbb{R}^n$ ，则

$$
T (a + b) = A (a + b) = A a + A b = T (a) + T (b),
$$

$$
T (\lambda a) = A (\lambda a) = \lambda A a = \lambda T (a).
$$

又，  $T$  的像空间就是由  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  所生成的向量空间

$$
T (\mathbb {R} ^ {n}) = \left\{y = x _ {1} a _ {1} + x _ {2} a _ {2} + \dots + x _ {n} a _ {n} \mid x _ {1}, x _ {2}, \dots , x _ {n} \in \mathbb {R} \right\},
$$

$T$  的核  $N_{T}$  就是齐次线性方程组  $\mathbf{A}\mathbf{x} = \mathbf{0}$  的解空间

# § 5 线性变换的矩阵表示式

上节例10中，关系式

$$
T (\boldsymbol {x}) = A \boldsymbol {x} (\boldsymbol {x} \in \mathbb {R} ^ {n})
$$

简单明了地表示出  $\mathbb{R}^n$  中的一个线性变换. 我们自然希望  $\mathbb{R}^n$  中任何一个线性变换都能用这样的关系式来表示. 为此, 考虑到  $\alpha_1 = Ae_1, \dots, \alpha_n = Ae_n$  ( $e_1, \dots, e_n$  为单位坐标向量), 即

$$
\boldsymbol {\alpha} _ {i} = T (\boldsymbol {e} _ {i}) (i = 1, 2, \dots , n),
$$

可见如果线性变换  $T$  有关系式  $T(\pmb {x}) = \pmb {A}\pmb{x}$  ，那么矩阵  $\mathbf{A}$  应以  $T(e_{i})$  为列向量.反之，如果一个线性变换  $T$  使  $T(e_i) = \alpha_i$  （  $i = 1,2,\dots ,n)$  ，那么  $T$  必有关系式

$$
\begin{array}{l} T (\boldsymbol {x}) = T \left[ \left(\boldsymbol {e} _ {1}, \dots , \boldsymbol {e} _ {n}\right) \boldsymbol {x} \right] = T \left(x _ {1} \boldsymbol {e} _ {1} + x _ {2} \boldsymbol {e} _ {2} + \dots + x _ {n} \boldsymbol {e} _ {n}\right) \\ = x _ {1} T \left(\boldsymbol {e} _ {1}\right) + x _ {2} T \left(\boldsymbol {e} _ {2}\right) + \dots + x _ {n} T \left(\boldsymbol {e} _ {n}\right) \\ = \left(T \left(e _ {1}\right), \dots , T \left(e _ {n}\right)\right) x = \left(\alpha_ {1}, \dots , \alpha_ {n}\right) x = A x. \\ \end{array}
$$

总之， $\mathbb{R}^n$  中任何线性变换  $T$  ，都能用关系式

$$
T (\boldsymbol {x}) = A \boldsymbol {x} (\boldsymbol {x} \in \mathbb {R} ^ {n})
$$

表示，其中  $A = (T(\pmb{e}_1), \dots, T(\pmb{e}_n))$

把上面的讨论推广到一般的线性空间，我们有

定义7 设  $T$  是线性空间  $V_{n}$  中的线性变换，在  $V_{n}$  中取定一个基  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$ ，如果这个基在变换  $T$  下的像（用这个基线性表示）为

$$
\left\{ \begin{array}{l} T (\alpha_ {1}) = a _ {1 1} \alpha_ {1} + a _ {2 1} \alpha_ {2} + \dots + a _ {n 1} \alpha_ {r}, \\ T (\alpha_ {2}) = a _ {1 2} \alpha_ {1} + a _ {2 2} \alpha_ {2} + \dots + a _ {n 2} \alpha_ {r}, \\ \dots \dots \dots \dots \\ T (\alpha_ {n}) = a _ {1 n} \alpha_ {1} + a _ {2 n} \alpha_ {2} + \dots + a _ {n n} \alpha_ {r}, \end{array} \right.
$$

记  $T(\alpha_{1},\alpha_{2},\dots ,\alpha_{n}) = (T(\alpha_{1}),T(\alpha_{2}),\dots ,T(\alpha_{n}))$  ，上式可表示为

$$
T \left(\alpha_ {1}, \alpha_ {2}, \dots , \alpha_ {n}\right) = \left(\alpha_ {1}, \alpha_ {2}, \dots , \alpha_ {n}\right) A, \tag {5}
$$

其中

$$
\boldsymbol {A} = \left( \begin{array}{c c c c} a _ {1 1} & a _ {1 2} & \dots & a _ {1 n} \\ a _ {2 1} & a _ {2 2} & \dots & a _ {2 n} \\ \vdots & \vdots & & \vdots \\ a _ {n 1} & a _ {n 2} & \dots & a _ {n n} \end{array} \right),
$$

那么，  $A$  就称为线性变换  $T$  在基  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  下的矩阵

显然，矩阵  $A$  由基的像  $T(\alpha_{1}),\dots ,T(\alpha_{n})$  惟一确定

如果给出一个矩阵  $A$  作为线性变换  $T$  在基  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  下的矩阵，也就是给出了这个基在变换  $T$  下的像，那么，根据变换  $T$  保持线性关系的特性，我们来推导变换  $T$  必须满足的关系式

$V_{n}$  中的任意元素记为  $\alpha = \sum_{i=1}^{n} x_{i} \alpha_{i}$ ，有

$$
\begin{array}{l} T \left(\sum_ {i = 1} ^ {n} x _ {i} \boldsymbol {\alpha} _ {i}\right) = \sum_ {i = 1} ^ {n} x _ {i} T (\boldsymbol {\alpha} _ {i}) \\ = \left(T \left(\boldsymbol {\alpha} _ {1}\right), T \left(\boldsymbol {\alpha} _ {2}\right), \dots , T \left(\boldsymbol {\alpha} _ {n}\right)\right) \left( \begin{array}{l} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right) \\ = \left(\alpha_ {1}, \alpha_ {2}, \dots , \alpha_ {n}\right) A \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right), \\ \end{array}
$$

即

$$
T \left[ \left(\alpha_ {1}, \alpha_ {2}, \dots , \alpha_ {n}\right) \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right) \right] = \left(\alpha_ {1}, \alpha_ {2}, \dots , \alpha_ {n}\right) A \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right). \tag {6}
$$

这个关系式惟一地确定一个变换  $T$  ，可以验证所确定的变换  $T$  是以  $\mathbf{A}$  为矩阵的线性变换.总之，以  $\mathbf{A}$  为矩阵的线性变换  $T$  由关系式(6）惟一确定

定义7和上面一段讨论表明，在  $V_{n}$  中取定一个基以后，由线性变换  $T$  可惟一地确定一个矩阵  $\mathbf{A}$ ，由一个矩阵  $\mathbf{A}$  也可惟一地确定一个线性变换  $T$ ，这样，在线性变换与矩阵之间就有一一对应的关系.

由关系式(6)，可见  $\pmb{\alpha}$  与  $T(\pmb {\alpha})$  在基  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  下的坐标分别为

$$
\boldsymbol {\alpha} = \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right), T (\boldsymbol {\alpha}) = \boldsymbol {A} \left( \begin{array}{c} x _ {1} \\ x _ {2} \\ \vdots \\ x _ {n} \end{array} \right),
$$

即按坐标表示，有

$$
T (\alpha) = A \alpha .
$$

例11 在  $P[x]_3$  中，取基

$$
p _ {1} = x ^ {3}, p _ {2} = x ^ {2}, p _ {3} = x, p _ {4} = 1,
$$

求微分运算D的矩阵

解

$$
\left\{ \begin{array}{l} \mathrm {D} p _ {1} = 3 x ^ {2} = 0 p _ {1} + 3 p _ {2} + 0 p _ {3} + 0 p _ {4}, \\ \mathrm {D} p _ {2} = 2 x = 0 p _ {1} + 0 p _ {2} + 2 p _ {3} + 0 p _ {4}, \\ \mathrm {D} p _ {3} = 1 = 0 p _ {1} + 0 p _ {2} + 0 p _ {3} + 1 p _ {4}, \\ \mathrm {D} p _ {4} = 0 = 0 p _ {1} + 0 p _ {2} + 0 p _ {3} + 0 p _ {4}, \end{array} \right.
$$

所以D在这组基下的矩阵为

$$
\boldsymbol {A} = \left( \begin{array}{c c c c} 0 & 0 & 0 & 0 \\ 3 & 0 & 0 & 0 \\ 0 & 2 & 0 & 0 \\ 0 & 0 & 1 & 0 \end{array} \right).
$$

例12 在  $\mathbb{R}^3$  中，  $T$  表示将向量投影到  $xOy$  平面的线性变换，即

$$
T (x i + y j + z k) = x i + y j.
$$

（1）取基为  $i,j,k$  ，求  $T$  的矩阵；

（2）取基为  $\alpha = i, \beta = j, \gamma = i + j + k$ ，求  $T$  的矩阵

解 (1)  $\left\{ \begin{array}{l} T i = i, \\ T j = j, \\ T k = 0, \end{array} \right.$

即

$$
T (\boldsymbol {i}, \boldsymbol {j}, \boldsymbol {k}) = (\boldsymbol {i}, \boldsymbol {j}, \boldsymbol {k}) \left( \begin{array}{c c c} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 0 \end{array} \right).
$$

(2)  $\left\{ \begin{array}{l} T\alpha = i = \alpha, \\ T\beta = j = \beta, \\ T\gamma = i + j = \alpha + \beta, \end{array} \right.$

即

$$
T (\alpha , \beta , \gamma) = (\alpha , \beta , \gamma) \left( \begin{array}{c c c} 1 & 0 & 1 \\ 0 & 1 & 1 \\ 0 & 0 & 0 \end{array} \right).
$$

由上例可见，同一个线性变换在不同的基下有不同的矩阵.一般地，我们有

定理3 设线性空间  $V_{n}$  中取定两个基

$$
\alpha_ {1}, \alpha_ {2}, \dots , \alpha_ {n}; \quad \beta_ {1}, \beta_ {2}, \dots , \beta_ {n},
$$

由基  $\alpha_{1},\alpha_{2},\dots ,\alpha_{n}$  到基  $\beta_{1},\beta_{2},\dots ,\beta_{n}$  的过渡矩阵为  $P,V_{n}$  中的线性变换  $T$  在这两个基下的矩阵依次为  $A$  和  $B$  ，那么  $B = P^{-1}AP$

证 按定理的假设，有

$$
\left(\boldsymbol {\beta} _ {1}, \dots , \boldsymbol {\beta} _ {n}\right) = \left(\alpha_ {1}, \dots , \alpha_ {n}\right) P,
$$

$P$  可逆；及

$$
T (\alpha_ {1}, \dots , \alpha_ {n}) = (\alpha_ {1}, \dots , \alpha_ {n}) A,
$$

$$
T \left(\boldsymbol {\beta} _ {1}, \dots , \boldsymbol {\beta} _ {n}\right) = \left(\boldsymbol {\beta} _ {1}, \dots , \boldsymbol {\beta} _ {n}\right) \boldsymbol {B},
$$

于是

$$
\begin{array}{l} \left(\boldsymbol {\beta} _ {1}, \dots , \boldsymbol {\beta} _ {n}\right) \boldsymbol {B} = T \left(\boldsymbol {\beta} _ {1}, \dots , \boldsymbol {\beta} _ {n}\right) = T \left[ \left(\boldsymbol {\alpha} _ {1}, \dots , \boldsymbol {\alpha} _ {n}\right) \boldsymbol {P} \right] \\ = \left[ T \left(\alpha_ {1}, \dots , \alpha_ {n}\right) \right] P = \left(\alpha_ {1}, \dots , \alpha_ {n}\right) A P \\ = \left(\beta_ {1}, \dots , \beta_ {n}\right) P ^ {- 1} A P, \\ \end{array}
$$

因为  $\beta_{1},\dots ,\beta_{n}$  线性无关，所以

$$
\boldsymbol {B} = \boldsymbol {P} ^ {- 1} \boldsymbol {A} \boldsymbol {P}.
$$

证毕

这定理表明  $A$  与  $B$  相似，且两个基之间的过渡矩阵  $\pmb{P}$  就是相似变换矩阵

例13 设  $V_{2}$  中的线性变换  $T$  在基  $\alpha_{1},\alpha_{2}$  下的矩阵为

$$
\boldsymbol {A} = \left( \begin{array}{c c} a _ {1 1} & a _ {1 2} \\ a _ {2 1} & a _ {2 2} \end{array} \right),
$$

求  $T$  在基  $\alpha_{2},\alpha_{1}$  下的矩阵

解  $(\alpha_{2},\alpha_{1}) = (\alpha_{1},\alpha_{2})\left( \begin{array}{cc}0 & 1\\ 1 & 0 \end{array} \right),$

即  $P = \left( \begin{array}{ll}0 & 1\\ 1 & 0 \end{array} \right)$  ，求得  $P^{-1} = \left( \begin{array}{ll}0 & 1\\ 1 & 0 \end{array} \right)$  ，于是  $T$  在基  $(\alpha_{2},\alpha_{1})$  下的矩阵为

$$
\boldsymbol {B} = \left( \begin{array}{l l} 0 & 1 \\ 1 & 0 \end{array} \right) \left( \begin{array}{l l} a _ {1 1} & a _ {1 2} \\ a _ {2 1} & a _ {2 2} \end{array} \right) \left( \begin{array}{l l} 0 & 1 \\ 1 & 0 \end{array} \right) = \left( \begin{array}{l l} a _ {2 1} & a _ {2 2} \\ a _ {1 1} & a _ {1 2} \end{array} \right) \left( \begin{array}{l l} 0 & 1 \\ 1 & 0 \end{array} \right) = \left( \begin{array}{l l} a _ {2 2} & a _ {2 1} \\ a _ {1 2} & a _ {1 1} \end{array} \right).
$$

定义8 线性变换  $T$  的像空间  $T(V_{n})$  的维数，称为线性变换  $T$  的秩显然，若  $\mathbf{A}$  是  $T$  的矩阵，则  $T$  的秩就是  $R(A)$

若  $T$  的秩为  $r$ , 则  $T$  的核  $N_{T}$  的维数为  $n - r$ .

# 习题六

1. 验证：

（1）2阶矩阵的全体  $S_{1}$

（2）主对角线上的元素之和等于0的2阶矩阵的全体  $S_{2}$

（3）2阶对称矩阵的全体  $S_{3}$

对于矩阵的加法和数乘运算构成线性空间，并写出各个空间的一个基

2. 验证：与向量  $(0,0,1)^{\mathrm{T}}$  不平行的全体3维数组向量，对于数组向量的加法和数乘运算不构成线性空间。

3. 在线性空间  $P[x]_3$  中，下列向量组是否为一个基？

(1)  $\mathrm{I}: 1 + x, x + x^2, 1 + x^3, 2 + 2x + x^2 + x^3$ ;

(2)  $\mathrm{II}: -1 + x, 1 - x^2, -2 + 2x + x^2, x^3$ .

4. 在  $\mathbb{R}^3$  中求向量  $\alpha = (7, 3, 1)^{\mathrm{T}}$  在基

$$
\boldsymbol {\alpha} _ {1} = (1, 3, 5) ^ {\mathrm {T}}, \boldsymbol {\alpha} _ {2} = (6, 3, 2) ^ {\mathrm {T}}, \boldsymbol {\alpha} _ {3} = (3, 1, 0) ^ {\mathrm {T}}
$$

中的坐标.

5. 在  $\mathbb{R}^3$  中，取两个基

$$
\boldsymbol {\alpha} _ {1} = (1, 2, 1) ^ {\mathrm {T}}, \boldsymbol {\alpha} _ {2} = (2, 3, 3) ^ {\mathrm {T}}, \boldsymbol {\alpha} _ {3} = (3, 7, - 2) ^ {\mathrm {T}};
$$

$$
\boldsymbol {\beta} _ {1} = (3, 1, 4) ^ {\mathrm {T}}, \boldsymbol {\beta} _ {2} = (5, 2, 1) ^ {\mathrm {T}}, \boldsymbol {\beta} _ {3} = (1, 1, - 6) ^ {\mathrm {T}},
$$

试求坐标变换公式

6. 在  $\mathbb{R}^4$  中取两个基

$$
\left\{ \begin{array}{l} e _ {1} = (1, 0, 0, 0) ^ {\mathrm {T}}, \\ e _ {2} = (0, 1, 0, 0) ^ {\mathrm {T}}, \\ e _ {3} = (0, 0, 1, 0) ^ {\mathrm {T}}, \\ e _ {4} = (0, 0, 0, 1) ^ {\mathrm {T}}, \end{array} \right. \quad \left\{ \begin{array}{l} \alpha_ {1} = (2, 1, - 1, 1) ^ {\mathrm {T}}, \\ \alpha_ {2} = (0, 3, 1, 0) ^ {\mathrm {T}}, \\ \alpha_ {3} = (5, 3, 2, 1) ^ {\mathrm {T}}, \\ \alpha_ {4} = (6, 6, 1, 3) ^ {\mathrm {T}}. \end{array} \right.
$$

（1）求由前一个基到后一个基的过渡矩阵；

（2）求向量  $(x_{1},x_{2},x_{3},x_{4})^{\mathrm{T}}$  在后一个基中的坐标；

（3）求在两个基中有相同坐标的向量

7. 设线性空间  $S_{1}$ （习题六第1题（1））中向量

$$
\boldsymbol {a} _ {1} = \left( \begin{array}{c c} 1 & 2 \\ 1 & 0 \end{array} \right), \boldsymbol {a} _ {2} = \left( \begin{array}{c c} - 1 & - 1 \\ 1 & 1 \end{array} \right), \boldsymbol {b} _ {1} = \left( \begin{array}{c c} 1 & 3 \\ 3 & 1 \end{array} \right), \boldsymbol {b} _ {2} = \left( \begin{array}{c c} 2 & - 1 \\ 4 & 1 \end{array} \right),
$$

（1）问  $b_{1}$  能否由  $a_{1}, a_{2}$  线性表示？  $b_{2}$  能否由  $a_{1}, a_{2}$  线性表示？

（2）求由向量组  $a_1, a_2, b_1, b_2$ ，所生成的向量空间  $L$  的维数和一个基

8. 说明  $xOy$  平面上变换  $T\binom{x}{y}=A\binom{x}{y}$  的几何意义，其中

（1）  $A = \left( \begin{array}{cc} - 1 & 0\\ 0 & 1 \end{array} \right);$

(2)  $A = \left( \begin{array}{ll}0 & 0\\ 0 & 1 \end{array} \right)$

(3)  $A = \left( \begin{array}{ll}0 & 1\\ 1 & 0 \end{array} \right)$

(4)  $A = \left( \begin{array}{rr}0 & 1\\ -1 & 0 \end{array} \right).$

9.  $n$  阶对称矩阵的全体  $V$  对于矩阵的线性运算构成一个  $\frac{n(n + 1)}{2}$  维线性空间.给出  $n$  阶可逆矩阵  $P$  ，以  $A$  表示  $V$  中的任一元素，试证合同变换

$$
T (A) = P ^ {\mathrm {T}} A P
$$

是  $V$  中的线性变换

10. 函数集合

$$
V _ {3} = \left\{\alpha = \left(a _ {2} x ^ {2} + a _ {1} x + a _ {0}\right) e ^ {x} \mid a _ {2}, a _ {1}, a _ {0} \in \mathbb {R} \right\}
$$

对于函数的线性运算构成3维线性空间.在  $V_{3}$  中取一个基

$$
\alpha_ {1} = x ^ {2} \mathrm {e} ^ {x}, \alpha_ {2} = x \mathrm {e} ^ {x}, \alpha_ {3} = \mathrm {e} ^ {x},
$$

求微分运算D在这个基下的矩阵

11.2 阶对称矩阵的全体

$$
V _ {3} = \left\{\boldsymbol {A} = \left( \begin{array}{l l} x _ {1} & x _ {2} \\ x _ {2} & x _ {3} \end{array} \right) \mid x _ {1}, x _ {2}, x _ {3} \in \mathbb {R} \right\}
$$

对于矩阵的线性运算构成3维线性空间.在  $V_{3}$  中取一个基

$$
\boldsymbol {A} _ {1} = \left( \begin{array}{l l} 1 & 0 \\ 0 & 0 \end{array} \right), \boldsymbol {A} _ {2} = \left( \begin{array}{l l} 0 & 1 \\ 1 & 0 \end{array} \right), \boldsymbol {A} _ {3} = \left( \begin{array}{l l} 0 & 0 \\ 0 & 1 \end{array} \right),
$$

在  $V_{3}$  中定义合同变换

$$
T (\boldsymbol {A}) = \left( \begin{array}{l l} 1 & 0 \\ 1 & 1 \end{array} \right) A \left( \begin{array}{l l} 1 & 1 \\ 0 & 1 \end{array} \right),
$$

求  $T$  在基  $A_{1}, A_{2}, A_{3}$  下的矩阵

# 部分习题答案

# 习题一

1. (1) -4; (2)  $3abc - a^3 - b^3 - c^3$ ; (3)  $(a - b)(b - c)(c - a)$ ; (4)  $-2(x^3 + y^3)$ .

2. (1) 0; (2) 4; (3) 5; (4) 3; (5)  $\frac{n(n - 1)}{2}$ ; (6)  $n(n - 1)$ .

3.  $-a_{11}a_{23}a_{32}a_{44}; a_{11}a_{23}a_{34}a_{42}$ .

4. (1) 0; (2) 0; (3) 4abcdef; (4) 0; (5) abcd+ab+cd+ad+1; (6) 16.

5.（1）-3或  $\pm \sqrt{3}$  ；（2）  $a,b$  或  $c$

8. (1)  $a^{n-2}(a^2 - 1)$ ; (2)  $[x + (n-1)a](x - a)^{n-1}$ ;

(3)  $\prod_{n+1 \geqslant i > j \geqslant 1} (i - j)$ ; (4)  $\prod_{i=1}^{n} (a_i d_i - b_i c_i)$ ; (5)  $1 + a_1 + \dots + a_n$ ;

(6)  $(-1)^{n-1}(n-1)2^{n-2}$ ; (7)  $a_{1}a_{2}\cdots a_{n}\left(1 + \sum_{i=1}^{n}\frac{1}{a_{i}}\right)$ .

9. 24.

# 习题二

1. (1)  $\begin{pmatrix} 35 \\ 6 \\ 49 \end{pmatrix}$ ; (2) 10; (3)  $\begin{pmatrix} -2 & 4 \\ -1 & 2 \\ -3 & 6 \end{pmatrix}$ ; (4)  $\begin{pmatrix} 6 & -7 & 8 \\ 20 & -5 & -6 \end{pmatrix}$ ;

(5)  $a_{11}x_1^2 + a_{22}x_2^2 + a_{33}x_3^2 + 2a_{12}x_1x_2 + 2a_{13}x_1x_3 + 2a_{23}x_2x_3$ .

2.  $3AB - 2A = \begin{pmatrix} -2 & 13 & 22\\ -2 & -17 & 20\\ 4 & 29 & -2 \end{pmatrix} ,A^{\mathrm{T}}B = \begin{pmatrix} 0 & 5 & 8\\ 0 & -5 & 6\\ 2 & 9 & 0 \end{pmatrix} .$

$x_{1} = -6z_{1} + z_{2} + 3z_{3},$ $x_{2} = 12z_{1} - 4z_{2} + 9z_{3},$ $x_{3} = -10z_{1} - z_{2} + 16z_{3}.$

5.（1）取  $A = \left( \begin{array}{rr}1 & 1\\ -1 & -1 \end{array} \right)\neq O$  而  $A^2 = O$

（2）取  $A = \left( \begin{array}{ll}1 & 0\\ 0 & 0 \end{array} \right)$  ，有  $A\neq O,A\neq E$  而  $A^2 = A$

（3）取  $A = \left( \begin{array}{ll}1 & 0\\ 0 & 0 \end{array} \right),X = \left( \begin{array}{ll}1 & 0\\ 0 & 0 \end{array} \right),Y = \left( \begin{array}{ll}1 & 0\\ 0 & 1 \end{array} \right)$  ，有  $X\neq Y$  而  $AX = AY.$

6. (1)  $A^2 = \begin{pmatrix} 1 & 0 \\ 2\lambda & 1 \end{pmatrix}, A^3 = \begin{pmatrix} 1 & 0 \\ 3\lambda & 1 \end{pmatrix}, \dots, A^k = \begin{pmatrix} 1 & 0 \\ k\lambda & 1 \end{pmatrix}$ ; (2)  $\left( \begin{array}{ccc} \lambda^4 & 4\lambda^3 & 6\lambda^2 \\ 0 & \lambda^4 & 4\lambda^3 \\ 0 & 0 & \lambda^4 \end{array} \right)$ .

7. (1)  $10^{25}E$ ,  $10^{25}\left( \begin{array}{cc}3 & 1\\ 1 & -3 \end{array} \right)$ ; (2)  $-8^{99}\left( \begin{array}{ccc}2 & 4 & 8\\ 1 & 2 & 4\\ -3 & -6 & -12 \end{array} \right)$ .

9. (1)  $\left( \begin{array}{cc}5 & -2\\ -2 & 1 \end{array} \right)$ ; (2)  $\left( \begin{array}{cc}\cos \theta & \sin \theta \\ -\sin \theta & \cos \theta \end{array} \right)$ ;

(3)  $\left( \begin{array}{rrr} - 2 & 1 & 0\\ -\frac{13}{2} & 3 & -\frac{1}{2}\\ -16 & 7 & -1 \end{array} \right);$  (4）  $\left( \begin{array}{cccc}\frac{1}{a_1} & & & 0\\ & \frac{1}{a_2} & & \\ & & \ddots & \\ 0 & & & \frac{1}{a_n} \end{array} \right).$

10.  $\left\{ \begin{array}{l} y_{1} = -7x_{1} - 4x_{2} + 9x_{3}, \\ y_{2} = 6x_{1} + 3x_{2} - 7x_{3}, \\ y_{3} = 3x_{1} + 2x_{2} - 4x_{3}. \end{array} \right.$

13.  $A^{-1} = \frac{1}{2} (A - E), (A + 2E)^{-1} = \frac{1}{4} (3E - A).$

14. (1)  $X = \begin{pmatrix} 2 & -23 \\ 0 & 8 \end{pmatrix}$ ; (2)  $X = \begin{pmatrix} -2 & 2 & 1 \\ -\frac{8}{3} & 5 & -\frac{2}{3} \end{pmatrix}$ ;

(3)  $X = \left( \begin{array}{ll}1 & 1\\ \frac{1}{4} & 0 \end{array} \right);$  (4）  $X = \frac{1}{3}\left( \begin{array}{rrr}23 & -7 & -13\\ -22 & 5 & 14 \end{array} \right).$

15. (1)  $\left\{ \begin{array}{l} x_{1} = 1, \\ x_{2} = 0, \\ x_{3} = 0; \end{array} \right.$  (2)  $\left\{ \begin{array}{l} x_{1} = 2, \\ x_{2} = -\frac{1}{2}, \\ x_{3} = \frac{1}{2}. \end{array} \right.$

16. -16.

0 3 317. -1 2 31 1 1 0

18.  $B = A + E = \begin{pmatrix} 2 & 0 & 1\\ 0 & 3 & 0\\ 1 & 0 & 2 \end{pmatrix} .$

19.  $B = 2A = 2\mathrm{diag}(1, - 2,1)$

20.  $B = \mathrm{diag}(6,6,6, - 1)$

1+2 4+2 2731 2732 3 -1-2 -4-2

1 1 1   
22.4 1 1 1 1 1

25.  $\begin{pmatrix} 1 & 2 & 5 & 2 \\ 0 & 1 & 2 & -4 \\ 0 & 0 & -4 & 3 \\ 0 & 0 & 0 & -9 \end{pmatrix}$ .

26.  $|A^8| = 10^{16}, A^4 = \begin{pmatrix} 5^4 & 0 & 0 & 0 \\ 0 & 5^4 & 0 & 0 \\ 0 & 0 & 2^4 & 0 \\ 0 & 0 & 2^6 & 2^4 \end{pmatrix}$ .

27.  $\left( \begin{array}{cc}O & B^{-1}\\ A^{-1} & O \end{array} \right).$

28. (1)  $\left( \begin{array}{rrrr}1 & -2 & 0 & 0\\ -2 & 5 & 0 & 0\\ 0 & 0 & 2 & -3\\ 0 & 0 & -5 & 8 \end{array} \right);\quad (2)\frac{1}{2}\left( \begin{array}{rrr}0 & 3 & -1\\ 0 & -4 & 2\\ 10 & 0 & 0 \end{array} \right).$

# 习题三

1. (1)  $\left( \begin{array}{cccc}1 & 0 & 0 & 5\\ 0 & 0 & 1 & -3\\ 0 & 0 & 0 & 0 \end{array} \right)$ ;

(2)  $\left( \begin{array}{cccc}0 & 1 & 0 & 5\\ 0 & 0 & 1 & 3\\ 0 & 0 & 0 & 0 \end{array} \right);$

(3)  $\left( \begin{array}{ccccc}1 & -1 & 0 & 2 & -3\\ 0 & 0 & 1 & -2 & 2\\ 0 & 0 & 0 & 0 & 0\\ 0 & 0 & 0 & 0 & 0 \end{array} \right);\quad (4)\left( \begin{array}{ccccc}1 & 0 & 2 & 0 & -2\\ 0 & 1 & -1 & 0 & 3\\ 0 & 0 & 0 & 1 & 4\\ 0 & 0 & 0 & 0 & 0 \end{array} \right).$

2.  $P = \left( \begin{array}{rrr} - 3 & 2 & 0\\ 2 & -1 & 0\\ 7 & -6 & 1 \end{array} \right),PA = \left( \begin{array}{rrr}1 & 0 & -1 & -2\\ 0 & 1 & 2 & 3\\ 0 & 0 & 0 & 0 \end{array} \right).$

3. (1)  $P=\left(\begin{array}{ll}1 & 3 \\ 2 & 5\end{array}\right), PA=\left(\begin{array}{lll}1 & 0 & 4 \\ 0 & 1 & 7\end{array}\right)$ ;

(2)  $Q = \left( \begin{array}{rrr}1 & 2 & 0\\ 3 & 5 & 0\\ -4 & -7 & 1 \end{array} \right),QA^{\mathrm{T}} = \left( \begin{array}{ll}1 & 0\\ 0 & 1\\ 0 & 0 \end{array} \right).$

4. (1)

$$
\left( \begin{array}{c c c} \frac {7}{6} & \frac {2}{3} & - \frac {3}{2} \\ - 1 & - 1 & 2 \\ - \frac {1}{2} & 0 & \frac {1}{2} \end{array} \right);
$$

(2）

$$
\left( \begin{array}{r r r r} 1 & 1 & - 2 & - 4 \\ 0 & 1 & 0 & - 1 \\ - 1 & - 1 & 3 & 6 \\ 2 & 1 & - 6 & - 1 0 \end{array} \right).
$$

5.  $x_{1} = 2, x_{2} = -\frac{1}{2}, x_{3} = \frac{1}{2}$ .

6. (1)  $\left( \begin{array}{rr}10 & 2\\ -15 & -3\\ 12 & 4 \end{array} \right)$ ;

(2）

$$
\left( \begin{array}{c c c} 2 & - 1 & - 1 \\ - 4 & 7 & 4 \end{array} \right);
$$

$$
\left( \begin{array}{c c c} 0 & 1 & - 1 \\ - 1 & 0 & 1 \\ 1 & - 1 & 0 \end{array} \right).
$$

7. 都可能有.

8.  $R(A)\geqslant R(B)\geqslant R(A) - 1.$

1 0 1 0 0 1 -1 0 0 0 0 0 1 0 0 0 0 0 0

10. (1)  $R = 2$ ; (2)  $R = 3$ ; (3)  $R = 3$ .

12. (1)  $k = 1$ ; (2)  $k = -2$ ; (3)  $k \neq 1$  且  $k \neq -2$ .

13. (1)  $\left( \begin{array}{l}x_{1}\\ x_{2}\\ x_{3}\\ x_{4} \end{array} \right) = c\left( \begin{array}{c}\frac{4}{3}\\ -3\\ \frac{4}{3}\\ 1 \end{array} \right)$  （  $c$  为任意常数）；

(2)  $\left( \begin{array}{l}x_{1}\\ x_{2}\\ x_{3}\\ x_{4} \end{array} \right) = c_{1}\left( \begin{array}{c} - 2\\ 1\\ 0\\ 0 \end{array} \right) + c_{2}\left( \begin{array}{l}1\\ 0\\ 0\\ 1 \end{array} \right)$  （  $c_{1},c_{2}$  为任意常数）；

（3）  $\begin{pmatrix} x_1 \\ x_2 \\ x_3 \\ x_4 \end{pmatrix} = c\begin{pmatrix} -\frac{1}{2} \\ \frac{7}{2} \\ \frac{5}{2} \\ 1 \end{pmatrix}$

（  $c$  为任意常数）；（4）

$\left( \begin{array}{l}x_{1}\\ x_{2}\\ x_{3}\\ x_{4} \end{array} \right) = c_{1}\left( \begin{array}{l}\frac{3}{17}\\ \frac{19}{17}\\ 1\\ 0 \end{array} \right) + c_{2}\left( \begin{array}{l} - \frac{13}{17}\\ -\frac{20}{17}\\ 0\\ 1 \end{array} \right)$  （  $c_{1},c_{2}$  为任意常数）.

14.（1）无解； (2）  $\begin{pmatrix} x \\ y \\ z \end{pmatrix} = c \begin{pmatrix} -2 \\ 1 \\ 1 \end{pmatrix} + \begin{pmatrix} -1 \\ 2 \\ 0 \end{pmatrix}$  （  $c$  为任意常数）；

（3）  $\left( \begin{array}{l}x\\ y\\ z\\ w \end{array} \right) = c_1\left( \begin{array}{c} - \frac{1}{2}\\ 1\\ 0\\ 0 \end{array} \right) + c_2\left( \begin{array}{c}\frac{1}{2}\\ 0\\ 1\\ 0 \end{array} \right) + \left( \begin{array}{c}\frac{1}{2}\\ 0\\ 0\\ 0 \end{array} \right)$

$(c_{1}, c_{2}$  为任意常数）；

(4)  $\left( \begin{array}{l}x\\ y\\ z\\ u \end{array} \right) = c_1\left( \begin{array}{l}\frac{1}{7}\\ \frac{5}{7}\\ 1\\ 0 \end{array} \right) + c_2\left( \begin{array}{l}\frac{1}{7}\\ -\frac{9}{7}\\ 0\\ 1 \end{array} \right) + \left( \begin{array}{l}\frac{6}{7}\\ -\frac{5}{7}\\ 0\\ 0 \end{array} \right)$  （  $c_{1},c_{2}$  为任意常数）.

15.  $\left\{ \begin{array}{l}x_{1} - 2x_{3} + 2x_{4} = 0,\\ x_{2} + 3x_{3} - 4x_{4} = 0. \end{array} \right.$

16. (1)  $\lambda \neq -\frac{1}{2}$  且  $\lambda \neq 2$ ；(2)  $\lambda = -\frac{1}{2}$

(3)  $\lambda = 2, \left( \begin{array}{c} x_{1} \\ x_{2} \\ x_{3} \end{array} \right) = c \left( \begin{array}{c} -1 \\ 1 \\ 0 \end{array} \right) + \left( \begin{array}{c} 3 \\ 0 \\ 1 \end{array} \right)$  （ $c$  为任意常数）.

17. (1)  $\lambda \neq 1$  ，且  $\lambda \neq -2$ ；(2)  $\lambda = -2$

(3)  $\lambda = 1$  ，  $\begin{pmatrix} x_1 \\ x_2 \\ x_3 \end{pmatrix} = c_1 \begin{pmatrix} -1 \\ 1 \\ 0 \end{pmatrix} + c_2 \begin{pmatrix} -1 \\ 0 \\ 1 \end{pmatrix} + \begin{pmatrix} 1 \\ 0 \\ 0 \end{pmatrix} (c_1, c_2$  为任意常数）.

18.  $\lambda = 1$  时有解  $\left( \begin{array}{l}x_{1}\\ x_{2}\\ x_{3} \end{array} \right) = c\left( \begin{array}{l}1\\ 1\\ 1 \end{array} \right) + \left( \begin{array}{l}1\\ 0\\ 0 \end{array} \right),\lambda = -2$  时有解  $\left( \begin{array}{l}x_{1}\\ x_{2}\\ x_{3} \end{array} \right) = c\left( \begin{array}{l}1\\ 1\\ 1 \end{array} \right) + \left( \begin{array}{l}2\\ 2\\ 0 \end{array} \right)$  （  $c$  为任意常数）

19.  $\lambda \neq 1$  ，且  $\lambda \neq 10$  时有惟一解；  $\lambda = 10$  时无解；  $\lambda = 1$  时有无限多解，解为

$\left( \begin{array}{l}x_{1}\\ x_{2}\\ x_{3} \end{array} \right) = c_{1}\left( \begin{array}{c} - 2\\ 1\\ 0 \end{array} \right) + c_{2}\left( \begin{array}{c}2\\ 0\\ 1 \end{array} \right) + \left( \begin{array}{l}1\\ 0\\ 0 \end{array} \right)$  （  $c_{1},c_{2}$  为任意常数）.

# 习题四

3.（1）线性相关；（2）线性无关

4.  $a = 2$  或  $a = -1$

6.  $b = c a_{1} - (1 + c) a_{2}, c \in \mathbb{R}$ .

7. 若  $a_1 = \begin{pmatrix} 1 \\ 0 \end{pmatrix}, a_2 = \begin{pmatrix} 0 \\ 0 \end{pmatrix}; b_1 = \begin{pmatrix} 0 \\ 0 \end{pmatrix}, b_2 = \begin{pmatrix} 0 \\ 1 \end{pmatrix}$ , 则  $a_1 + b_1, a_2 + b_2$  线性无关.

11.（1）线性无关；（2）线性无关；（3）线性相关

13. (1)  $2, a_{1}, a_{2}$ ; (2)  $2, a_{1}, a_{2}$ .

14.（1）  $a_1, a_2, a_3$  为最大无关组， $a_4 = \frac{8}{5} a_1 - a_2 + 2a_3$ ;

(2)  $a_{1}, a_{2}, a_{3}$  为最大无关组,  $a_{4} = a_{1} + 3a_{2} - a_{3}, a_{5} = -a_{2} + a_{3}$ .

15.  $a = 2, b = 5$

16.  $R_{D} = 3$

20. (1)  $\pmb{B} = \begin{pmatrix} 0 & 0 & 0 \\ 1 & 0 & 3 \\ 0 & 1 & -1 \end{pmatrix}$ ;

(2)  $|\mathbf{A}| = 0$ .

21. (1)  $\pmb{\xi}_{1} = \begin{pmatrix} 0 \\ 1 \\ 0 \\ 4 \end{pmatrix}$ ,  $\pmb{\xi}_{2} = \begin{pmatrix} -4 \\ 0 \\ 1 \\ -3 \end{pmatrix}$ ;

(2)  $\pmb{\xi}_{1} = \begin{pmatrix} 1 \\ 7 \\ 0 \\ 19 \end{pmatrix}, \pmb{\xi}_{2} = \begin{pmatrix} 0 \\ 0 \\ 1 \\ 2 \end{pmatrix}$ ;

（3）  $(\pmb {\xi}_1,\pmb {\xi}_2,\dots ,\pmb{\xi}_{n - 1}) = \left( \begin{array}{cccc}1 & & & \\ & 1 & & \\ & & \ddots & \\ & & & 1\\ -n & -n + 1 & \dots & -2 \end{array} \right).$

1 0   
22. 5 2   
8 1   
0 1

23.  $\left\{ \begin{array}{l}x_{1} - 2x_{2} + x_{3} = 0,\\ 2x_{1} - 3x_{2} + x_{4} = 0. \end{array} \right.$

24. (1)  $\mathrm{I}:\pmb{\xi}_{1} = \begin{pmatrix} -1 \\ 1 \\ 0 \\ 1 \end{pmatrix}, \pmb{\xi}_{2} = \begin{pmatrix} 0 \\ 0 \\ 1 \\ 0 \end{pmatrix}; \mathrm{II}:\pmb{\xi}_{1} = \begin{pmatrix} 1 \\ 1 \\ 0 \\ -1 \end{pmatrix}, \pmb{\xi}_{2} = \begin{pmatrix} -1 \\ 0 \\ 1 \\ 1 \end{pmatrix}$ ; (2)  $x = c\begin{pmatrix} -1 \\ 1 \\ 2 \\ 1 \end{pmatrix}$  （ $c$  为任意实数）.

27. (1)  $\pmb{\eta} = \begin{pmatrix} -8 \\ 13 \\ 0 \\ 2 \end{pmatrix}, \pmb{\xi} = \begin{pmatrix} -1 \\ 1 \\ 1 \\ 0 \end{pmatrix}$ ;

(2)  $\pmb{\eta} = \begin{pmatrix} -17 \\ 0 \\ 14 \\ 0 \end{pmatrix}, \pmb{\xi}_1 = \begin{pmatrix} -9 \\ 1 \\ 7 \\ 0 \end{pmatrix}, \pmb{\xi}_2 = \begin{pmatrix} -4 \\ 0 \\ \frac{7}{2} \\ 1 \end{pmatrix}$ .

3 2 2 2 4 5 6 （c为任意实数）. 5 5

29. (1)  $\alpha = -4$  且  $\beta \neq 0$ ; (2)  $\alpha \neq -4$ ;

(3)  $\alpha = -4$  ，且  $\beta = 0, b = c a_{1} - (2c + 1) a_{2} + a_{3}$  （ $c$  为任意实数）.

31.  $x = c\left( \begin{array}{r}1\\ -2\\ 1\\ 0 \end{array} \right) + \left( \begin{array}{r}1\\ 1\\ 1\\ 1 \end{array} \right)$  （c为任意实数）

35.  $V_{1}$  是，  $V_{2}$  不是

37.  $\pmb{v}_{1} = 2\pmb{a}_{1} + 3\pmb{a}_{2} - \pmb{a}_{3},\pmb{v}_{2} = 3\pmb{a}_{1} - 3\pmb{a}_{2} - 2\pmb{a}_{3}$

38. (1)  $\left( \begin{array}{rrr}2 & 3 & 4\\ 0 & -1 & 0\\ -1 & 0 & -1 \end{array} \right);$

(2)  $\left( \begin{array}{l} - 8\\ -1\\ 5 \end{array} \right).$

# 习题五

1.  $\lambda = -2, c = (-2, 2, -1)^{\mathrm{T}}$ .

2. (1)  $p_1 = \frac{1}{\sqrt{3}} \begin{pmatrix} 1 \\ 1 \\ 1 \end{pmatrix}, p_2 = \frac{1}{\sqrt{2}} \begin{pmatrix} -1 \\ 0 \\ 1 \end{pmatrix}, p_3 = \frac{1}{\sqrt{6}} \begin{pmatrix} 1 \\ -2 \\ 1 \end{pmatrix}$ ;

(2)  $p_1 = \frac{1}{\sqrt{3}}\left( \begin{array}{c} 1 \\ 0 \\ -1 \\ 1 \end{array} \right), p_2 = \frac{1}{\sqrt{15}}\left( \begin{array}{c} 1 \\ -3 \\ 2 \\ 1 \end{array} \right), p_3 = \frac{1}{\sqrt{35}}\left( \begin{array}{c} -1 \\ 3 \\ 3 \\ 4 \end{array} \right)$ .

3.（1）不是； （2）是

6. (1)  $\lambda = -1$  为三重根， $p = \begin{pmatrix} 1 \\ 1 \\ -1 \end{pmatrix}$

(2)  $\lambda_{1} = -1, \lambda_{2} = 9, \lambda_{3} = 0$ ;  $p_{1} = \begin{pmatrix} -1 \\ 1 \\ 0 \end{pmatrix}$ ,  $p_{2} = \begin{pmatrix} 1 \\ 1 \\ 2 \end{pmatrix}$ ,  $p_{3} = \begin{pmatrix} -1 \\ -1 \\ 1 \end{pmatrix}$ ;

(3)  $\lambda_{1} = \lambda_{2} = 1, \lambda_{3} = \lambda_{4} = -1, (p_{1}, p_{2}, p_{3}, p_{4}) = \left( \begin{array}{cccc} 1 & 0 & 0 & -1 \\ 0 & 1 & -1 & 0 \\ 0 & 1 & 1 & 0 \\ 1 & 0 & 0 & 1 \end{array} \right)$ .

12. 18.

13. 25.

15.  $x = 3$

16. (1)  $a = -3, b = 0, \lambda = -1$ ; (2) 不能.

17.  $A^{100} = \begin{pmatrix} 1 & 0 & 5^{100} - 1 \\ 0 & 5^{100} & 0 \\ 0 & 0 & 5^{100} \end{pmatrix}$ .

18. (1)  $A = \left( \begin{array}{cc} 1 - p & q \\ p & 1 - q \end{array} \right)$ ;

(2)  $\binom{x_{r}}{y_{r}} = A^{n}\binom{x_{0}}{y_{0}} = \frac{1}{2(p+q)}\binom{2q+(p-q)r^{n}}{2p+(q-p)r^{n}}$ ，其中  $r=1-p-q$ .

19. (1)  $P = \frac{1}{3} \begin{pmatrix} 1 & 2 & 2 \\ 2 & 1 & -2 \\ 2 & -2 & 1 \end{pmatrix}, P^{-1} A P = \begin{pmatrix} -2 & & \\ & 1 & \\ & & 4 \end{pmatrix}$ ;

(2)  $P = \left( \begin{array}{ccc} \frac{1}{3} & 0 & \frac{4}{3\sqrt{2}} \\ \frac{2}{3} & \frac{1}{\sqrt{2}} & -\frac{1}{3\sqrt{2}} \\ -\frac{2}{3} & \frac{1}{\sqrt{2}} & \frac{1}{3\sqrt{2}} \end{array} \right), P^{-1}AP = \left( \begin{array}{ccc} 10 & & \\ & 1 & \\ & & 1 \end{array} \right).$

20.  $x = 4,y = 5,P = \left( \begin{array}{ccc}\frac{1}{\sqrt{2}} & \frac{2}{3} & \frac{1}{3\sqrt{2}}\\ 0 & \frac{1}{3} & -\frac{4}{3\sqrt{2}}\\ -\frac{1}{\sqrt{2}} & \frac{2}{3} & \frac{1}{3\sqrt{2}} \end{array} \right).$

21.  $A = \begin{pmatrix} -2 & 3 & -3\\ -4 & 5 & -3\\ -4 & 4 & -2 \end{pmatrix} .$

22.  $A = \frac{1}{3}\left( \begin{array}{rrr} - 1 & 0 & 2\\ 0 & 1 & 2\\ 2 & 2 & 0 \end{array} \right).$

23.  $A = \left( \begin{array}{lll}4 & 1 & 1\\ 1 & 4 & 1\\ 1 & 1 & 4 \end{array} \right).$

24. (2)  $\lambda_{1} = \sum_{i=1}^{n} a_{i}^{2}, \lambda_{2} = \cdots = \lambda_{n} = 0, (\pmb{p}_{1}, \pmb{p}_{2}, \cdots, \pmb{p}_{n}) = \left( \begin{array}{cccc} a_{1} & -a_{2} & \cdots & -a_{n} \\ a_{2} & a_{1} & \cdots & a_{n-1} \\ \vdots & \vdots & & \vdots \\ a_{n} & a_{n-1} & \cdots & a_{1} \end{array} \right)$ .

25. (1)  $-2\left( \begin{array}{ll}1 & 1\\ 1 & 1 \end{array} \right)$ ; (2)  $2\left( \begin{array}{rrr}1 & 1 & -2\\ 1 & 1 & -2\\ -2 & -2 & 4 \end{array} \right)$ .

26. (1)  $f = (x, y, z) \left( \begin{array}{lll} 1 & 2 & 1 \\ 2 & 4 & 2 \\ 1 & 2 & 1 \end{array} \right) \left( \begin{array}{l} x \\ y \\ z \end{array} \right);$

(2)  $f = (x, y, z)\left( \begin{array}{rrr} 1 & -1 & -2 \\ -1 & 1 & -2 \\ -2 & -2 & -7 \end{array} \right)\left( \begin{array}{l} x \\ y \\ z \end{array} \right)$ ;

(3)  $f = \left(x_{1}, x_{2}, x_{3}\right)\left( \begin{array}{rrr} 1 & -1 & 0 \\ -1 & 1 & 3 \\ 0 & 3 & 1 \end{array} \right)\left( \begin{array}{l} x_{1} \\ x_{2} \\ x_{3} \end{array} \right).$

27. (1)  $\left( \begin{array}{ll}2 & 2\\ 2 & 1 \end{array} \right)$ ; (2)  $\left( \begin{array}{lll}1 & 3 & 5\\ 3 & 5 & 7\\ 5 & 7 & 9 \end{array} \right)$ .

28. (1)  $\left( \begin{array}{l}x_{1}\\ x_{2}\\ x_{3} \end{array} \right) = \left( \begin{array}{ccc}1 & 0 & 0\\ 0 & \frac{1}{\sqrt{2}} & \frac{1}{\sqrt{2}}\\ 0 & \frac{1}{\sqrt{2}} & -\frac{1}{\sqrt{2}} \end{array} \right)\left( \begin{array}{l}y_{1}\\ y_{2}\\ y_{3} \end{array} \right),f = 2y_{1}^{2} + 5y_{2}^{2} + y_{3}^{2};$

(2)  $\left( \begin{array}{l}x_{1}\\ x_{2}\\ x_{3} \end{array} \right) = \left( \begin{array}{ccc}\frac{1}{\sqrt{3}} & \frac{1}{\sqrt{2}} & -\frac{1}{\sqrt{6}}\\ \frac{1}{\sqrt{3}} & 0 & \frac{2}{\sqrt{6}}\\ -\frac{1}{\sqrt{3}} & \frac{1}{\sqrt{2}} & \frac{1}{\sqrt{6}} \end{array} \right)\left( \begin{array}{l}y_{1}\\ y_{2}\\ y_{3} \end{array} \right),f = 2y_{1}^{2} + y_{2}^{2} - y_{3}^{2}.$

29.  $\left( \begin{array}{l}x\\ y\\ z \end{array} \right) = \left( \begin{array}{ccc}0 & \frac{4}{3\sqrt{2}} & \frac{1}{3}\\ \frac{1}{\sqrt{2}} & -\frac{1}{3\sqrt{2}} & \frac{2}{3}\\ \frac{1}{\sqrt{2}} & \frac{1}{3\sqrt{2}} & -\frac{2}{3} \end{array} \right)\left( \begin{array}{l}u\\ v\\ w \end{array} \right), 2v^2 +11w^2 = 1.$

31. (1)  $f(\mathbf{C}\mathbf{y}) = y_1^2 + y_2^2 - y_3^2$ ,  $C = \begin{pmatrix} 1 & -\frac{1}{\sqrt{2}} & 3 \\ 0 & \frac{1}{\sqrt{2}} & -1 \\ 0 & 0 & 1 \end{pmatrix}$  (  $|C| = \frac{1}{\sqrt{2}}$ );

(2)  $f(\mathbf{C}\mathbf{y}) = y_1^2 - y_2^2 + y_3^2, \mathbf{C} = \begin{pmatrix} 1 & 1 & -1 \\ 0 & 1 & 0 \\ 0 & -1 & 1 \end{pmatrix} (|\mathbf{C}| = 1)$ ;

(3)  $f(\mathbf{C}\mathbf{y}) = y_1^2 +y_2^2 +y_3^2,\mathbf{C} = \frac{1}{\sqrt{2}}\left( \begin{array}{rrr}1 & -1 & -1\\ 0 & 2 & 2\\ 0 & 0 & 1 \end{array} \right)(|\mathbf{C}| = \sqrt{2}).$

32.  $-\frac{4}{5} < a < 0.$

33.（1）负定；（2）正定

# 习题六

1. 各个线性空间的基可取为

(1)  $\pmb{\alpha}_{1} = \left( \begin{array}{ll}1 & 0\\ 0 & 0 \end{array} \right),\pmb{\alpha}_{2} = \left( \begin{array}{ll}0 & 1\\ 0 & 0 \end{array} \right),\pmb{\alpha}_{3} = \left( \begin{array}{ll}0 & 0\\ 1 & 0 \end{array} \right),\pmb{\alpha}_{4} = \left( \begin{array}{ll}0 & 0\\ 0 & 1 \end{array} \right)$ ;

(2)  $\pmb{\alpha}_{1} = \left( \begin{array}{cc}1 & 0\\ 0 & -1 \end{array} \right),\pmb{\alpha}_{2} = \left( \begin{array}{cc}0 & 1\\ 0 & 0 \end{array} \right),\pmb{\alpha}_{3} = \left( \begin{array}{cc}0 & 0\\ 1 & 0 \end{array} \right)$ ;

(3)  $\pmb{\alpha}_{1} = \begin{pmatrix} 1 & 0 \\ 0 & 0 \end{pmatrix}, \pmb{\alpha}_{2} = \begin{pmatrix} 0 & 0 \\ 0 & 1 \end{pmatrix}, \pmb{\alpha}_{3} = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$ .

3.（1）不是； （2）是

4.  $(1, -2, 6)^{\mathrm{T}}$ .

5. 设  $\alpha$  在  $\alpha_{1}, \alpha_{2}, \alpha_{3}$  下的坐标是  $(x_{1}, x_{2}, x_{3})^{\mathrm{T}}$ , 在  $\beta_{1}, \beta_{2}, \beta_{3}$  下的坐标是  $(x_{1}', x_{2}', x_{3}')^{\mathrm{T}}$ , 有

$$
\left( \begin{array}{c} {x _ {1} ^ {\prime}} \\ {x _ {2} ^ {\prime}} \\ {x _ {3} ^ {\prime}} \end{array} \right) = \left( \begin{array}{c c c} {1 3} & {1 9} & {4 3} \\ {- 9} & {- 1 3} & {- 3 0} \\ {7} & {1 0} & {2 4} \end{array} \right) \left( \begin{array}{c} {x _ {1}} \\ {x _ {2}} \\ {x _ {3}} \end{array} \right), \quad \text {或} \quad \left( \begin{array}{c} {x _ {1}} \\ {x _ {2}} \\ {x _ {3}} \end{array} \right) = \left( \begin{array}{c c c} {- 1 2} & {- 2 6} & {- 1 1} \\ {6} & {1 1} & {3} \\ {1} & {3} & {2} \end{array} \right) \left( \begin{array}{c} {x _ {1} ^ {\prime}} \\ {x _ {2} ^ {\prime}} \\ {x _ {3} ^ {\prime}} \end{array} \right).
$$

$$
\begin{array}{l} 6. (1) P = \left( \begin{array}{r r r r} 2 & 0 & 5 & 6 \\ 1 & 3 & 3 & 6 \\ - 1 & 1 & 2 & 1 \\ 1 & 0 & 1 & 3 \end{array} \right); \\ \left( \begin{array}{l} x _ {1} ^ {\prime} \\ x _ {2} ^ {\prime} \\ x _ {3} ^ {\prime} \\ x _ {4} ^ {\prime} \end{array} \right) = \frac {1}{2 7} \left( \begin{array}{c c c c} 1 2 & 9 & - 2 7 & - 3 3 \\ 1 & 1 2 & - 9 & - 2 3 \\ 9 & 0 & 0 & - 1 8 \\ - 7 & - 3 & 9 & 2 6 \end{array} \right) \left( \begin{array}{l} x _ {1} \\ x _ {2} \\ x _ {3} \\ x _ {4} \end{array} \right); \\ (3) k (1, 1, 1, - 1) ^ {T}. \\ \end{array}
$$

7.（1）能，不能；（2）维数  $= 3$  ，基可选为  $a_1, a_2, b_2$

8.（1）关于  $y$  轴对称；（2）投影到  $y$  轴；（3）关于直线  $y = x$  对称；（4）顺时针方向旋转  $90^{\circ}$

$$
\begin{array}{l} 1 0. \left( \begin{array}{c c c} 1 & 0 & 0 \\ 2 & 1 & 0 \\ 0 & 1 & 1 \end{array} \right). \\ 1 1. \left( \begin{array}{c c c} 1 & 0 & 0 \\ 1 & 1 & 0 \\ 1 & 2 & 1 \end{array} \right). \\ \end{array}
$$