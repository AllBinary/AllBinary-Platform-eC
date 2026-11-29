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
      TransformInfoData jtemp2;
        this.name = value;
        jtemp2 = TransformInfoData_getInstance();
        
        this.getPropertiesHashMap().put(jtemp2.NAME, this.name);
   }
   virtual void setStoreName(JString value)
   {
      StoreFrontData jtemp4;
        this.storeName = value;
        jtemp4 = StoreFrontData_getInstance();
        
        this.getPropertiesHashMap().put(jtemp4.NAME, this.storeName);
   }
   virtual void setObjectFile(JString value)
   {
      TransformInfoData jtemp6;
        this.objectFile = value;
        jtemp6 = TransformInfoData_getInstance();
        
        this.getPropertiesHashMap().put(jtemp6.OBJECTFILENAME, this.objectFile);
   }
   virtual void setObject(JString value)
   {
      TransformInfoData jtemp8;
        this.anyType = value;
        jtemp8 = TransformInfoData_getInstance();
        
        this.getPropertiesHashMap().put(jtemp8.OBJECT, this.anyType);
   }
   virtual void setTemplateFile(JString value)
   {
      TransformInfoData jtemp10;
        this.templateFile = value;
        jtemp10 = TransformInfoData_getInstance();
        
        this.getPropertiesHashMap().put(jtemp10.TEMPLATEFILENAME, this.templateFile);
   }
   virtual void setTemplate(JString value)
   {
      TransformInfoData jtemp12;
        this.template = value;
        jtemp12 = TransformInfoData_getInstance();
        
        this.getPropertiesHashMap().put(jtemp12.TEMPLATE, this.template);
   }
   virtual void setDataFile(JString value)
   {
      TransformInfoData jtemp14;
        this.dataFile = value;
        jtemp14 = TransformInfoData_getInstance();
        
        this.getPropertiesHashMap().put(jtemp14.DATAFILENAME, this.dataFile);
   }
   virtual void setData(JString value)
   {
      TransformInfoData jtemp16;
        this.data = value;
        jtemp16 = TransformInfoData_getInstance();
        
        this.getPropertiesHashMap().put(jtemp16.DATA, this.data);
   }
   virtual void setObjectConfigFile(JString value)
   {
      TransformInfoData jtemp18;
        this.objectConfigFile = value;
        jtemp18 = TransformInfoData_getInstance();
        
        this.getPropertiesHashMap().put(jtemp18.OBJECTCONFIGFILENAME, this.objectConfigFile);
   }
   virtual void setObjectConfig(JString value)
   {
      TransformInfoData jtemp20;
        this.objectConfig = value;
        jtemp20 = TransformInfoData_getInstance();
        
        this.getPropertiesHashMap().put(jtemp20.OBJECTCONFIG, this.objectConfig);
   }
   virtual void setType(JString value)
   {
      OutputTypeData jtemp22;
      LogConfigTypeFactory jtemp23;
        this.type = value;
        jtemp22 = OutputTypeData_getInstance();
        
        this.getPropertiesHashMap().put(jtemp22.NAME, this.type);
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


