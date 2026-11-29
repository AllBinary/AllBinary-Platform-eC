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
// package org.allbinary.business.context.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TableMappingInterface"
import "ContextConfigurationInterface"
import "StdUtil"
import "HashMap"
import "ContextConfigurationData"
import "BasicArrayListD"
import "BasicArrayList"

public class ContextConfigurationTableMapping : JObject
{
public:
   JObject contextConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }
   ContextConfigurationTableMapping jinit_ContextConfigurationTableMapping_1(JObject contextConfigurationInterface)
   {
      jinit_JObject_0();
      {
        this.contextConfigurationInterface = contextConfigurationInterface;
      }
      return this;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp1;
        HashMap hashMap;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        return hashMap;
   }
   virtual JObject getKey()
   {
      ContextConfigurationData jtemp2;
        jtemp2 = ContextConfigurationData_getInstance();
        return jtemp2.NAME;
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        return vector;
   }
};


void ContextConfigurationTableMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


