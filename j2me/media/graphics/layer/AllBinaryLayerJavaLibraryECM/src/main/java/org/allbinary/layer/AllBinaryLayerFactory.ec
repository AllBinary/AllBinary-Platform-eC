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
// package org.allbinary.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayerFactoryInterface"
import "Rectangle"
import "AllBinaryLayer"
import "StringUtil"
import "ViewPosition"

public class AllBinaryLayerFactory : JObject
{
public:
   Rectangle rectangle;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinaryLayerFactoryInterface") || JObject::jimplements(jname);
   }
   AllBinaryLayerFactory jinit_AllBinaryLayerFactory_1(Rectangle rectangle)
   {
      jinit_JObject_0();
      {
        this.rectangle = rectangle;
      }
      return this;
   }
   virtual AllBinaryLayer getInstance()
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return (AllBinaryLayer { }).jinit_AllBinaryLayer_3(jtemp1.EMPTY_STRING, this.rectangle, ViewPosition_getInstanceD());
   }
};


void AllBinaryLayerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


