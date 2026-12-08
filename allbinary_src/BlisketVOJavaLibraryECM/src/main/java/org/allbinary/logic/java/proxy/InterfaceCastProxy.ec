/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.logic.java.proxy
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InvocationHandler"
import "Proxy"
import "Method"

public class InterfaceCastProxy : JObject
{
public:
   JObject anyType;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "InvocationHandler") || JObject::jimplements(jname);
   }
   InterfaceCastProxy jinit_InterfaceCastProxy_1(JObject anyType)
   {
      jinit_JObject_0();
      {
        this.anyType = anyType;
      }
      return this;
   }
   virtual JObject invoke(JObject proxyObject, Method proxyMethod, JObject * proxyArgs)
   {
        JString methodName;
        Method realMethod;
        methodName = proxyMethod.getName();
        
        realMethod = JR_getClass(this.anyType).getMethod(methodName, proxyMethod.getParameterTypes());
        if (!realMethod.isAccessible()) {
            realMethod.setAccessible(true);
        }
        return proxyMethod.invoke(this.anyType, (void *)(proxyArgs));
   }
};


void InterfaceCastProxy_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject InterfaceCastProxy_newInstance(JObject anyType)
{
        
        
        return Proxy_newProxyInstance(JR_getClass(anyType).getClassLoader(), JR_getClass(anyType).getInterfaces(), (InterfaceCastProxy { }).jinit_InterfaceCastProxy_1(anyType));
}


