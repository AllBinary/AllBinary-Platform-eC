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
import "StdUtil"
import "ABHashtable"
import "BasicColor"
import "BasicColorFactory"

public class BasicColorCacheFactory : JObject
{
public:
   ABHashtable hashtable;

   void jfields_BasicColorCacheFactory()
   {
      StdUtil jtemp1;
    jtemp1 = StdUtil_getInstance();
    this.hashtable = jtemp1.createHashtable();
   }
   BasicColorCacheFactory jinit_BasicColorCacheFactory_0()
   {
      jinit_JObject_0();
      jfields_BasicColorCacheFactory();
      {
      }
      return this;
   }
   virtual void add(BasicColor basicDefaultColor)
   {
        this.hashtable.put_2_ObjectObject((Integer { }).jinit_Integer_1(basicDefaultColor.intValue()), basicDefaultColor);
   }
   virtual BasicColor getAndOrCreate(Integer integer)
   {
      BasicColorFactory jtemp2;
        BasicColor basicColor;
        basicColor = ((BasicColor)(this.hashtable.get_(integer)));
        if (basicColor == null) {
            jtemp2 = BasicColorFactory_getInstance();
            basicColor = jtemp2.createInstance(integer.intValue());
            this.hashtable.put_2_ObjectObject(integer, basicColor);
        }
        return basicColor;
   }
};

BasicColorCacheFactory BasicColorCacheFactory_instance;

void BasicColorCacheFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicColorCacheFactory_instance = (BasicColorCacheFactory { }).jinit_BasicColorCacheFactory_0();
}

BasicColorCacheFactory BasicColorCacheFactory_getInstance()
{
        return (BasicColorCacheFactory_jclinit(), BasicColorCacheFactory_instance);
}


