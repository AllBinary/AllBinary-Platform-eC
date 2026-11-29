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
// package org.allbinary.logic.communication.smtp.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicEmailInfo"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"

public class EmailInfo : JObject
{
public:
   LogUtil logUtil;
   BasicEmailInfo basicEmailInfo;
   JString htmlAttachment;
   JString contentBase;

   void jfields_EmailInfo()
   {
    this.logUtil = LogUtil_getInstance();
   }
   EmailInfo jinit_EmailInfo_1(BasicEmailInfo basicEmailInfo)
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_EmailInfo();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.EMAILLOGGING)) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.init(basicEmailInfo, null, null);
      }
      return this;
   }
   EmailInfo jinit_EmailInfo_3(BasicEmailInfo basicEmailInfo, JString htmlAttachment, JString contentBase)
   {
      LogConfigTypeFactory jtemp2;
      jinit_JObject_0();
      jfields_EmailInfo();
      {
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.EMAILLOGGING)) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.init(basicEmailInfo, null, null);
      }
      return this;
   }
   void init(BasicEmailInfo basicEmailInfo, JString htmlAttachment, JString contentBase)
   {
        this.basicEmailInfo = basicEmailInfo;
        this.htmlAttachment = htmlAttachment;
        this.contentBase = contentBase;
   }
   virtual BasicEmailInfo getBasicEmailInfo()
   {
        return this.basicEmailInfo;
   }
   virtual JString getHtmlAttachment()
   {
        return this.htmlAttachment;
   }
   virtual JString getContentBase()
   {
        return this.contentBase;
   }
   virtual JString toString()
   {
      BasicEmailInfo jtemp3;
        jtemp3 = this.getBasicEmailInfo();
        return JR_concat(JR_ofString(JR_lit("Email Info: \n ")), JR_ofString(jtemp3.toString()));
   }
};


void EmailInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


