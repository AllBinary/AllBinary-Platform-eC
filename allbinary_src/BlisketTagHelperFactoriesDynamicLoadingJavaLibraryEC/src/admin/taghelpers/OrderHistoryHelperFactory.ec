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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TagHelperFactoryInterface"
import "HelperFactory"
import "HashMap"
import "PageContext"
import "LicensingException"

public class OrderHistoryHelperFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TagHelperFactoryInterface") || JObject::jimplements(jname);
   }
   OrderHistoryHelperFactory jinit_OrderHistoryHelperFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance2(HashMap hashMap, PageContext pageContext)
   {
        return HelperFactory_getInstance4((OrderHistoryHelperFactory_jclinit(), OrderHistoryHelperFactory_FACTORYNAME), (OrderHistoryHelperFactory_jclinit(), OrderHistoryHelperFactory_CLASSNAME), hashMap, pageContext);
   }
};

JString OrderHistoryHelperFactory_CLASSNAME;
JString OrderHistoryHelperFactory_FACTORYNAME;

void OrderHistoryHelperFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OrderHistoryHelperFactory_CLASSNAME = JR_lit("admin.taghelpers.OrderHistoryHelper");
   
   OrderHistoryHelperFactory_FACTORYNAME = JR_lit("OrderHistoryHelperFactory");
}


