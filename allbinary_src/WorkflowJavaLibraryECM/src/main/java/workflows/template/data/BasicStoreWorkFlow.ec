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
// package workflows.template.data
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicWorkFlow"
import "StoreWorkFlowInterface"
import "HashMap"
import "PageContext"
import "StoreFrontData"

public class BasicStoreWorkFlow : BasicWorkFlow
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "StoreWorkFlowInterface") || !strcmp(jname, "WorkFlowInterface") || BasicWorkFlow::jimplements(jname);
   }
   BasicStoreWorkFlow jinit_BasicStoreWorkFlow_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      {
        jinit_BasicWorkFlow_2(propertiesHashMap, pageContext);
      }
      return this;
   }
   virtual JString getStoreName()
   {
      HashMap jtemp1;
      StoreFrontData jtemp2;
        jtemp2 = StoreFrontData_getInstance();
        jtemp1 = this.getPropertiesHashMap();
        return ((JString)(jtemp1.get_(jtemp2.NAME)));
   }
};


void BasicStoreWorkFlow_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


