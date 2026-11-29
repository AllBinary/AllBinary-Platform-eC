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
// package org.allbinary.logic.java.anyType.clazz.loader
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ClassLoaderUtil : JObject
{
public:
   ClassLoaderUtil jinit_ClassLoaderUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void ClassLoaderUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString ClassLoaderUtil_getName(JObject anyType)
{
        ClassLoader classLoader;
        
        classLoader = JR_getClass(anyType).getClassLoader();
        if (classLoader != null) {
            
            return JR_concat(JR_ofString(JR_lit("ClassLoader: ")), JR_ofString(JR_getClass(classLoader).getName()));
        }
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("Unable to get ClassLoader")));
}


