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
// package org.allbinary.util
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Enumeration"
import "BasicArrayListD"
import "BasicArrayList"

//ArkTs does not have this.  So this is for the ArkTs build.
public class EnumerationUtil : JObject
{
public:

   EnumerationUtil jinit_EnumerationUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual bool hasMoreElements(JObject enumeration)
   {
        return ((bool (*)(void *))JR_method(enumeration, "hasMoreElements"))(enumeration);
   }
   virtual JObject nextElement(JObject enumeration)
   {
        return ((JObject)((void * (*)(void *))JR_method(enumeration, "nextElement"))(enumeration));
   }
   virtual JObject * getAsArray(JObject enumeration)
   {
        BasicArrayList basicArrayList;
        basicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        while (this.hasMoreElements(enumeration)) {
            basicArrayList.add(this.nextElement(enumeration));
        }
        return basicArrayList.toArray();
   }
};

EnumerationUtil EnumerationUtil_instance;

void EnumerationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   EnumerationUtil_instance = (EnumerationUtil { }).jinit_EnumerationUtil_0();
}

EnumerationUtil EnumerationUtil_getInstance()
{
        return (EnumerationUtil_jclinit(), EnumerationUtil_instance);
}


