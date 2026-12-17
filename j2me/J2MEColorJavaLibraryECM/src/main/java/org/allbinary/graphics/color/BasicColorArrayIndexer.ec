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
// package org.allbinary.graphics.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicColor"
import "CircularIndexUtil"

public class BasicColorArrayIndexer : JObject
{
public:
   BasicColor * basicColorArray;
   CircularIndexUtil circularIndexUtil;
   BasicColorArrayIndexer jinit_BasicColorArrayIndexer_1(BasicColor * basicColorArray)
   {
      jinit_JObject_0();
      {
        this.basicColorArray = basicColorArray;
        this.circularIndexUtil = CircularIndexUtil_createInstance(JR_len(this.basicColorArray));
      }
      return this;
   }
   virtual void next()
   {
        this.circularIndexUtil.next();
   }
   virtual BasicColor get_()
   {
        return this.basicColorArray[JR_index((void *)(this.basicColorArray), this.circularIndexUtil.getIndex())];
   }
   virtual BasicColor * getBasicColorArray()
   {
        return this.basicColorArray;
   }
};


void BasicColorArrayIndexer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


