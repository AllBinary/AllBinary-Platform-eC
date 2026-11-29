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
// package org.allbinary.logic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ABVector"
import "ABHashtable"
import "ABHashMap"
import "ABStack"

//ActualPlatform
public class StdUtil : JObject
{
public:
   ABVector EMPTY_VECTOR;
   ABHashtable NULL_TABLE;
   ABHashMap NULL_MAP;

   void jfields_StdUtil()
   {
    this.EMPTY_VECTOR = this.createVector();
    this.NULL_TABLE = this.createHashtable();
    this.NULL_MAP = this.createHashMap();
   }

   StdUtil jinit_StdUtil_0()
   {
      jinit_JObject_0();
      jfields_StdUtil();
      return this;
   }
   virtual ABStack createStack()
   {
        return (ABStack { }).jinit_ABStack_0();
   }
   virtual ABVector createVector()
   {
        return (ABVector { }).jinit_ABVector_0();
   }
   virtual ABHashtable createHashtable()
   {
        return (ABHashtable { }).jinit_ABHashtable_0();
   }
   virtual ABHashMap createHashMap()
   {
        return (ABHashMap { }).jinit_ABHashMap_0();
   }
};

StdUtil StdUtil_instance;

void StdUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StdUtil_instance = (StdUtil { }).jinit_StdUtil_0();
}

StdUtil StdUtil_getInstance()
{
        return (StdUtil_jclinit(), StdUtil_instance);
}


