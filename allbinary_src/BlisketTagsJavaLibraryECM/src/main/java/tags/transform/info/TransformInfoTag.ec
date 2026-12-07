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
// package tags.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ModifyTag"
import "LogUtil"
import "TransformInfoRequestHelperFactory"
import "TagHelperFactoryInterface"
import "TransformInfoData"
import "StoreFrontData"
import "OutputTypeData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbResponseHandler"
import "JspTagException"

public class TransformInfoTag : ModifyTag
{
public:
   LogUtil logUtil;
   JString name;
   JString storeName;
   JString objectFile;
   JString anyType;
   JString objectConfigFile;
   JString objectConfig;
   JString templateFile;
   JString template;
   JString dataFile;
   JString data;
   JString type;

   void jfields_TransformInfoTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformInfoTag jinit_TransformInfoTag_0()
   {
      {
        jinit_ModifyTag_1((TransformInfoRequestHelperFactory { }).jinit_TransformInfoRequestHelperFactory_0());
        jfields_TransformInfoTag();
      }
      return this;
   }
   TransformInfoTag jinit_TransformInfoTag_1(JObject tagHelperFactoryInterface)
   {
      {
        jinit_ModifyTag_1(tagHelperFactoryInterface);
        jfields_TransformInfoTag();
      }
      return this;
   }
   virtual void setName(JString value)
   {
      HashMap jtemp1;
      TransformInfoData jtemp2;
        this.name = value;
        jtemp2 = TransformInfoData_getInstance();
        jtemp1 = this.getPropertiesHashMap();
        jtemp1.put(jtemp2.NAME, this.name);
   }
   virtual void setStoreName(JString value)
   {
      HashMap jtemp3;
      StoreFrontData jtemp4;
        this.storeName = value;
        jtemp4 = StoreFrontData_getInstance();
        jtemp3 = this.getPropertiesHashMap();
        jtemp3.put(jtemp4.NAME, this.storeName);
   }
   virtual void setObjectFile(JString value)
   {
      HashMap jtemp5;
      TransformInfoData jtemp6;
        this.objectFile = value;
        jtemp6 = TransformInfoData_getInstance();
        jtemp5 = this.getPropertiesHashMap();
        jtemp5.put(jtemp6.OBJECTFILENAME, this.objectFile);
   }
   virtual void setObject(JString value)
   {
      HashMap jtemp7;
      TransformInfoData jtemp8;
        this.anyType = value;
        jtemp8 = TransformInfoData_getInstance();
        jtemp7 = this.getPropertiesHashMap();
        jtemp7.put(jtemp8.OBJECT, this.anyType);
   }
   virtual void setTemplateFile(JString value)
   {
      HashMap jtemp9;
      TransformInfoData jtemp10;
        this.templateFile = value;
        jtemp10 = TransformInfoData_getInstance();
        jtemp9 = this.getPropertiesHashMap();
        jtemp9.put(jtemp10.TEMPLATEFILENAME, this.templateFile);
   }
   virtual void setTemplate(JString value)
   {
      HashMap jtemp11;
      TransformInfoData jtemp12;
        this.template = value;
        jtemp12 = TransformInfoData_getInstance();
        jtemp11 = this.getPropertiesHashMap();
        jtemp11.put(jtemp12.TEMPLATE, this.template);
   }
   virtual void setDataFile(JString value)
   {
      HashMap jtemp13;
      TransformInfoData jtemp14;
        this.dataFile = value;
        jtemp14 = TransformInfoData_getInstance();
        jtemp13 = this.getPropertiesHashMap();
        jtemp13.put(jtemp14.DATAFILENAME, this.dataFile);
   }
   virtual void setData(JString value)
   {
      HashMap jtemp15;
      TransformInfoData jtemp16;
        this.data = value;
        jtemp16 = TransformInfoData_getInstance();
        jtemp15 = this.getPropertiesHashMap();
        jtemp15.put(jtemp16.DATA, this.data);
   }
   virtual void setObjectConfigFile(JString value)
   {
      HashMap jtemp17;
      TransformInfoData jtemp18;
        this.objectConfigFile = value;
        jtemp18 = TransformInfoData_getInstance();
        jtemp17 = this.getPropertiesHashMap();
        jtemp17.put(jtemp18.OBJECTCONFIGFILENAME, this.objectConfigFile);
   }
   virtual void setObjectConfig(JString value)
   {
      HashMap jtemp19;
      TransformInfoData jtemp20;
        this.objectConfig = value;
        jtemp20 = TransformInfoData_getInstance();
        jtemp19 = this.getPropertiesHashMap();
        jtemp19.put(jtemp20.OBJECTCONFIG, this.objectConfig);
   }
   virtual void setType(JString value)
   {
      HashMap jtemp21;
      OutputTypeData jtemp22;
      LogConfigTypeFactory jtemp23;
        this.type = value;
        jtemp22 = OutputTypeData_getInstance();
        jtemp21 = this.getPropertiesHashMap();
        jtemp21.put(jtemp22.NAME, this.type);
        jtemp23 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.JSPTAG)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("TransformInfoTag type set: ")), JR_ofString(this.type)), this, JR_lit("setType"));
        }
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getObjectFile()
   {
        return this.objectFile;
   }
   virtual int doStartTag()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { int jreturnValue = ModifyTag::doStartTag(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (ModifyTag_jclinit(), ModifyTag_SKIP_BODY);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void TransformInfoTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


