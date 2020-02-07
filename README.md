# mytomcat
tomcat8.5源码学习
1、启动配置
  找到org.apache.catalina.startup.Bootstrap，在运行main方法前配置VM options如下：
    -Dcatalina.home=catalina-home
    -Dcatalina.base=catalina-home
    -Djava.endorsed.dirs=catalina-home/endorsed
    -Djava.io.tmpdir=catalina-home/temp
    -Djava.util.logging.manager=org.apache.juli.ClassLoaderLogManager
    -Djava.util.logging.config.file=catalina-home/conf/logging.properties
