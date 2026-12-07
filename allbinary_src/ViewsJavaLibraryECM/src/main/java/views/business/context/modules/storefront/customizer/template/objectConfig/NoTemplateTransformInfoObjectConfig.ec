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
// package views.business.context.modules.storefront.customizer.template.objectConfig
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformInfoObjectConfig"
import "LogUtil"
import "TransformInfoInterface"
import "Document"
import "XmlDocumentHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StdUtil"
import "HashMap"
import "TransformInfoObjectConfigData"
import "StoreFrontData"
import "TransformInfoData"
import "TransformTemplateCustomizerUtil"
import "Replace"
import "DomDocumentHelper"

public class NoTemplateTransformInfoObjectConfig : TransformInfoObjectConfig
{
public:
   LogUtil logUtil;

   void jfields_NoTemplateTransformInfoObjectConfig()
   {
    this.logUtil = LogUtil_getInstance();
   }
   NoTemplateTransformInfoObjectConfig jinit_NoTemplateTransformInfoObjectConfig_1(JObject transformInfoInterface)
   {
      {
        jinit_TransformInfoObjectConfig_1(transformInfoInterface);
        jfields_NoTemplateTransformInfoObjectConfig();
      }
      return this;
   }
   NoTemplateTransformInfoObjectConfig jinit_NoTemplateTransformInfoObjectConfig_2(JObject transformInfoInterface, Document document)
   {
      {
        jinit_TransformInfoObjectConfig_2(transformInfoInterface, document);
        jfields_NoTemplateTransformInfoObjectConfig();
        this.setDocument(this.generate(this.toXmlDoc()));
      }
      return this;
   }
   NoTemplateTransformInfoObjectConfig jinit_NoTemplateTransformInfoObjectConfig_3(JObject transformInfoInterface, JString name, JString type)
   {
      {
        jinit_TransformInfoObjectConfig_3(transformInfoInterface, name, type);
        jfields_NoTemplateTransformInfoObjectConfig();
        this.setDocument(this.generate(this.toXmlDoc()));
      }
      return this;
   }
   virtual Document generate(Document objectConfigDocument)
   {
      LogConfigTypeFactory jtemp1;
      JObject jtemp2;
      JObject jtemp3;
      StdUtil jtemp4;
      TransformInfoObjectConfigData jtemp5;
      StoreFrontData jtemp6;
      TransformInfoData jtemp7;
      TransformTemplateCustomizerUtil jtemp8;
      JObject jtemp9;
      JObject jtemp10;
      TransformInfoData jtemp11;
      LogConfigTypeFactory jtemp12;
        JString docString;
        JString storeName;
        JString viewName;
        HashMap hashMap;
        JString VARKEY;
        JString pageName;
        Replace replace;
        Document newObjectConfigDocument;
        docString = XmlDocumentHelper_toString1(objectConfigDocument);
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Initial ObjectConfig: ")), JR_ofString(docString)), this, JR_lit("generate()"));
        }
        jtemp2 = this.getTransformInfoInterface();
        storeName = ((JString)((void * (*)(void *))JR_method(jtemp2, "getStoreName"))(jtemp2));
        jtemp3 = this.getTransformInfoInterface();
        viewName = ((JString)((void * (*)(void *))JR_method(jtemp3, "getName"))(jtemp3));
        jtemp4 = StdUtil_getInstance();
        hashMap = jtemp4.createHashMap();
        jtemp5 = TransformInfoObjectConfigData_getInstance();
        VARKEY = jtemp5.VARKEY;
        jtemp6 = StoreFrontData_getInstance();
        hashMap.put(JR_concat(JR_ofString(VARKEY), JR_ofString(jtemp6.NAME)), storeName);
        jtemp7 = TransformInfoData_getInstance();
        hashMap.put(JR_concat(JR_ofString(VARKEY), JR_ofString(jtemp7.OWNER)), viewName);
        jtemp9 = this.getTransformInfoInterface();
        jtemp10 = this.getTransformInfoInterface();
        jtemp8 = TransformTemplateCustomizerUtil_getInstance();
        pageName = jtemp8.getPageNameHack(((JString)((void * (*)(void *))JR_method(jtemp9, "getName"))(jtemp9)), ((JString)((void * (*)(void *))JR_method(jtemp10, "getStoreName"))(jtemp10)));
        jtemp11 = TransformInfoData_getInstance();
        hashMap.put(JR_concat(JR_ofString(VARKEY), JR_ofString(jtemp11.PARTIAL)), pageName);
        replace = (Replace { }).jinit_Replace_1(hashMap);
        newObjectConfigDocument = DomDocumentHelper_create_1_String(replace.all(docString));
        jtemp12 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Final ObjectConfig: ")), JR_ofString(XmlDocumentHelper_toString1(newObjectConfigDocument))), this, JR_lit("generate()"));
        }
        return newObjectConfigDocument;
   }
};


void NoTemplateTransformInfoObjectConfig_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


