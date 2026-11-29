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
import "TagHelper"
import "StoreFrontInterface"
import "StoreFrontData"
import "StringUtil"
import "StoreFront"
import "StoreFrontFactory"
import "Replace"
import "CommonSeps"
import "HashMap"
import "PageContext"

public class StoreFrontHelper : TagHelper
{
public:
   JObject storeFrontInterface;
   JString currentLocation;
   JString currentHomeLocation;
   StoreFrontHelper jinit_StoreFrontHelper_2(HashMap hashMap, PageContext pageContext)
   {
      StoreFrontData jtemp1;
      Replace jtemp2;
      CommonSeps jtemp3;
      Replace jtemp4;
      CommonSeps jtemp5;
      jinit_TagHelper_0();
      {
        JString storeName;
        jtemp1 = StoreFrontData_getInstance();
        storeName = ((JString)(hashMap.get_(jtemp1.NAME)));
        if (storeName != null) {
            this.storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
            jtemp3 = CommonSeps_getInstance();
            jtemp2 = (Replace { }).jinit_Replace_2_StringString(jtemp3.SPACE, JR_lit("%20"));
            this.currentLocation = jtemp2.all(JR_concat(JR_ofString(((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getCurrentHostName"))(this.storeFrontInterface))), JR_ofString(((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getCurrentHostNamePath"))(this.storeFrontInterface)))));
            jtemp5 = CommonSeps_getInstance();
            jtemp4 = (Replace { }).jinit_Replace_2_StringString(jtemp5.SPACE, JR_lit("%20"));
            this.currentHomeLocation = jtemp4.all(JR_concat(JR_ofString(((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getCurrentHomeHostName"))(this.storeFrontInterface))), JR_ofString(((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getCurrentHomeHostNamePath"))(this.storeFrontInterface)))));
        } else {
            StringUtil stringUtil;
            stringUtil = StringUtil_getInstance();
            this.storeFrontInterface = (StoreFront { }).jinit_StoreFront_0();
            this.currentLocation = stringUtil.EMPTY_STRING;
            this.currentHomeLocation = stringUtil.EMPTY_STRING;
        }
      }
      return this;
   }
   virtual JString getCurrentLocation()
   {
        return this.currentLocation;
   }
   virtual JString getCurrentHomeLocation()
   {
        return this.currentHomeLocation;
   }
};


void StoreFrontHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


