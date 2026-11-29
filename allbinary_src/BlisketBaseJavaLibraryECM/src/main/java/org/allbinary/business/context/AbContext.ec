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
// package org.allbinary.business.context
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "HashMap"
import "PageContext"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "WeblisketSession"
import "WeblisketSessionInterface"

public class AbContext : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   HashMap propertiesHashMap;
   PageContext pageContext;

   void jfields_AbContext()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   AbContext jinit_AbContext_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_AbContext();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Properties HashMap: ")), JR_ofString(propertiesHashMap.toString())), this, this.commonStrings.CONSTRUCTOR);
        }
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
      }
      return this;
   }
   virtual JObject getWeblisketSession()
   {
        return (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(this.propertiesHashMap, this.pageContext);
   }
   virtual PageContext getPageContext()
   {
        return this.pageContext;
   }
   virtual HashMap getPropertiesHashMap()
   {
        return this.propertiesHashMap;
   }
};


void AbContext_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


