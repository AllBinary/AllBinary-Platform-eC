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
import "CommandTag"
import "LogUtil"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StdUtil"

public class PropertiesTag : CommandTag
{
public:
   LogUtil logUtil;
   HashMap propertiesHashMap;

   void jfields_PropertiesTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PropertiesTag jinit_PropertiesTag_0()
   {
      LogConfigTypeFactory jtemp1;
      StdUtil jtemp2;
      jinit_CommandTag_0();
      jfields_PropertiesTag();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.JSPTAG)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        jtemp2 = StdUtil_getInstance();
        this.propertiesHashMap = jtemp2.createHashMap();
      }
      return this;
   }
   virtual HashMap getPropertiesHashMap()
   {
        return this.propertiesHashMap;
   }
   virtual int doEndTag()
   {
      LogConfigTypeFactory jtemp3;
      StdUtil jtemp4;
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.JSPTAG)) {
            this.logUtil.putF(JR_lit("Tag Ended"), this, JR_lit("doEndTag"));
        }
        jtemp4 = StdUtil_getInstance();
        this.propertiesHashMap = jtemp4.createHashMap();
        return (CommandTag_jclinit(), CommandTag_EVAL_PAGE);
   }
};


void PropertiesTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


