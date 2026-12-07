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
// package tags
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PropertiesTag"
import "LogUtil"
import "TagHelperFactoryInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class HelperTag : PropertiesTag
{
public:
   LogUtil logUtil;
   JObject tagHelperFactoryInterface;
   JObject anyType;

   void jfields_HelperTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   HelperTag jinit_HelperTag_1(JObject tagHelperFactoryInterface)
   {
      LogConfigTypeFactory jtemp1;
      jinit_PropertiesTag_0();
      jfields_HelperTag();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.JSPTAG)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        this.tagHelperFactoryInterface = tagHelperFactoryInterface;
      }
      return this;
   }
   virtual void setHelper()
   {
      LogConfigTypeFactory jtemp2;
      HashMap jtemp3;
        if (this.anyType == null) {
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.JSPTAG)) {
                jtemp3 = this.getPropertiesHashMap();
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Creating TagHelper with: \n")), JR_ofString(jtemp3.toString())), this, JR_lit("doStartTag"));
            }
            this.anyType = ((JObject)((void * (*)(void *, void *, void *))JR_method(this.tagHelperFactoryInterface, "getInstance2"))(this.tagHelperFactoryInterface, this.getPropertiesHashMap(), this.pageContext));
        }
   }
   virtual JObject getHelper()
   {
        return this.anyType;
   }
   virtual int doEndTag()
   {
      LogConfigTypeFactory jtemp4;
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.JSPTAG)) {
            this.logUtil.putF(JR_lit("Tag Ended"), this, JR_lit("doEndTag"));
        }
        this.anyType = null;
        return PropertiesTag::doEndTag();
   }
};


void HelperTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


