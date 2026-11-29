/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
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
import "NullUtil"
import "BasicArrayList"

public class NullXmlRpcHandler : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "XmlRpcHandler") || JObject::jimplements(jname);
   }

   NullXmlRpcHandler jinit_NullXmlRpcHandler_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject execute_2_StringBasicArrayList(JString method, BasicArrayList params)
   {
      NullUtil jtemp1;
        jtemp1 = NullUtil_getInstance();
        return jtemp1.NULL_OBJECT;
   }
};

NullXmlRpcHandler NullXmlRpcHandler_NULL_XML_RPC_HANDLER;

void NullXmlRpcHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullXmlRpcHandler_NULL_XML_RPC_HANDLER = (NullXmlRpcHandler { }).jinit_NullXmlRpcHandler_0();
}


