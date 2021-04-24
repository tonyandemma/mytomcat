rem 参考网站 https://www.cnblogs.com/visec479/p/4152827.html
rem 生成服务端证书
"%JAVA_HOME%\bin\keytool" -genkey -v -alias tomcat -keyalg RSA -keystore ./server.keystore -dname "CN=tony,OU=org-unit,O=org,L=chengdu,ST=high-tec,C=CN" -validity 3650 -storepass lblhz2008 -keypass lblhz2008
echo 服务端证书存放路径:
rem 生成客户端证书
"%JAVA_HOME%\bin\keytool" -genkey -v -alias tony -keyalg RSA -storetype PKCS12 -keystore ./tony.p12 -dname "CN=tony,OU=org-unit,O=org,L=chengdu,ST=high-tec,C=CN" -validity 3650 -storepass tony1234 -keypass tony1234
rem 让服务器信任客户端证书
"%JAVA_HOME%\bin\keytool"  -export -alias tony -keystore ./tony.p12 -storetype PKCS12 -storepass tony1234 -rfc -file ./tony.cer
"%JAVA_HOME%\bin\keytool" -import -alias tony -v -file ./tony.cer -keystore ./server.keystore -storepass lblhz2008 < myint.inf
echo y
rem ----------------------------------------------------------------
rem -------在目录下的/conf/server.xml，做以下配置-------------------
rem <Connector port="443" prDefaultServletotocol="HTTP/1.1" SSLEnabled="true"
rem    maxThreads="150" scheme="https" secure="true"
rem    clientAuth="true" sslProtocol="TLS"
rem    keystoreFile="server.keystore" keystorePass="lblhz2008"
rem    truststoreFile="server.keystore" truststorePass="lblhz2008"
rem />
rem --------------------导入客户端证书-----------------------------
rem 双击tony.p12导入证书
rem --------------------------------------------------------------