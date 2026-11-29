// Generated Code Do Not Modify
// package org.apache.xmlrpc
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "XmlRpcHandler"
import "URL"
import "MalformedURLException"
import "NullUtil"
import "BasicArrayList"
import "XmlRpcException"
import "IOException"
import "CryptInterface"

public class XmlRpcClient : JObject
{
public:
   URL url;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "XmlRpcHandler") || JObject::jimplements(jname);
   }
   XmlRpcClient jinit_XmlRpcClient_1(JString url)
   {
      jinit_JObject_0();
      {
        this.url = (URL { }).jinit_URL_1(url);
      }
      return this;
   }
   virtual URL getURL()
   {
        return this.url;
   }
   virtual void setBasicAuthentication(JString user, JString password)
   {
   }
   virtual JObject execute_2_StringBasicArrayList(JString method, BasicArrayList params)
   {
      NullUtil jtemp1;
        jtemp1 = NullUtil_getInstance();
        return jtemp1.NULL_OBJECT;
   }
   virtual JObject executeWithCrypt(JString method, BasicArrayList params, JObject cryptInterface)
   {
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        return jtemp2.NULL_OBJECT;
   }
};


void XmlRpcClient_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


