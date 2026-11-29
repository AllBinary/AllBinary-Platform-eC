// Generated Code Do Not Modify
// package org.apache.xmlrpc
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class XmlRpcException : Exception
{
public:
   XmlRpcException jinit_XmlRpcException_2(int code, JString message)
   {
      {
        jinit_Exception_1(message);
      }
      return this;
   }
};


void XmlRpcException_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


