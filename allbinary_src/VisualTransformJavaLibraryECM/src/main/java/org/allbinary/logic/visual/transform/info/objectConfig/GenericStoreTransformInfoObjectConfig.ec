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
// package org.allbinary.logic.visual.transform.info.objectConfig
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformInfoObjectConfig"
import "LogUtil"
import "AbeClientInformationInterface"
import "TransformInfoInterface"
import "Document"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "TransformInfoHttp"
import "XmlDocumentHelper"
import "HashMap"
import "TransformInfoObjectConfigData"
import "StoreFrontData"
import "TransformTemplateCustomizerUtil"
import "TransformInfoData"
import "StdUtil"
import "StringUtil"
import "CommonSeps"
import "RootTransformInfoData"
import "TransformTemplateFactory"
import "TransformTemplateInterface"
import "Replace"
import "DomDocumentHelper"

public class GenericStoreTransformInfoObjectConfig : TransformInfoObjectConfig
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;

   void jfields_GenericStoreTransformInfoObjectConfig()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GenericStoreTransformInfoObjectConfig jinit_GenericStoreTransformInfoObjectConfig_2(JObject abeClientInformation, JObject transformInfoInterface)
   {
      {
        jinit_TransformInfoObjectConfig_1(transformInfoInterface);
        jfields_GenericStoreTransformInfoObjectConfig();
        this.abeClientInformation = abeClientInformation;
      }
      return this;
   }
   GenericStoreTransformInfoObjectConfig jinit_GenericStoreTransformInfoObjectConfig_3(JObject abeClientInformation, JObject transformInfoInterface, Document document)
   {
      {
        jinit_TransformInfoObjectConfig_2(transformInfoInterface, document);
        jfields_GenericStoreTransformInfoObjectConfig();
        this.abeClientInformation = abeClientInformation;
        this.setDocument(this.generate_1(this.toXmlDoc()));
      }
      return this;
   }
   GenericStoreTransformInfoObjectConfig jinit_GenericStoreTransformInfoObjectConfig_4(JObject abeClientInformation, JObject transformInfoInterface, JString name, JString type)
   {
      {
        jinit_TransformInfoObjectConfig_3(transformInfoInterface, name, type);
        jfields_GenericStoreTransformInfoObjectConfig();
        this.abeClientInformation = abeClientInformation;
        this.setDocument(this.generate_1(this.toXmlDoc()));
      }
      return this;
   }
   virtual Document generate_1(Document objectConfigDocument)
   {
      LogConfigTypeFactory jtemp1;
      JObject jtemp2;
        TransformInfoHttp transformInfoHttpStoreInterface;
        JString objectConfigDocumentString;
        HashMap replaceHashMap;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("TransformInfo: "));
            if (this.getTransformInfoInterface() != null) {
                jtemp2 = this.getTransformInfoInterface();
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(jtemp2, "getName"))(jtemp2)));
            } else {
                stringBuffer.append(JR_lit("No Owner!?#@"));
            }
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("generate()"));
        }
        transformInfoHttpStoreInterface = ((TransformInfoHttp)(this.getTransformInfoInterface()));
        objectConfigDocumentString = XmlDocumentHelper_toString1(objectConfigDocument);
        replaceHashMap = this.createReplaceHashMap(transformInfoHttpStoreInterface, objectConfigDocumentString);
        return this.generate_2(objectConfigDocumentString, replaceHashMap);
   }
   HashMap createReplaceHashMap(TransformInfoHttp transformInfoHttpStoreInterface, JString objectConfigDocumentString)
   {
      StoreFrontData jtemp3;
      TransformTemplateCustomizerUtil jtemp4;
      JObject jtemp5;
      TransformInfoData jtemp6;
        JString storeName;
        HashMap hashMap;
        TransformInfoObjectConfigData transformInfoObjectConfigData;
        JString pageName;
        storeName = transformInfoHttpStoreInterface.getStoreName();
        hashMap = this.createHashMap(transformInfoHttpStoreInterface, objectConfigDocumentString);
        transformInfoObjectConfigData = TransformInfoObjectConfigData_getInstance();
        jtemp3 = StoreFrontData_getInstance();
        hashMap.put(JR_concat(JR_ofString(transformInfoObjectConfigData.VARKEY), JR_ofString(jtemp3.NAME)), storeName);
        jtemp5 = this.getTransformInfoInterface();
        jtemp4 = TransformTemplateCustomizerUtil_getInstance();
        pageName = jtemp4.getPageNameHack(((JString)((void * (*)(void *))JR_method(jtemp5, "getName"))(jtemp5)), storeName);
        jtemp6 = TransformInfoData_getInstance();
        hashMap.put(JR_concat(JR_ofString(transformInfoObjectConfigData.VARKEY), JR_ofString(jtemp6.PARTIAL)), pageName);
        return hashMap;
   }
   HashMap createHashMap(TransformInfoHttp transformInfoHttpStoreInterface, JString objectConfigDocumentString)
   {
      StdUtil jtemp7;
      StringUtil jtemp8;
      TransformInfoData jtemp9;
      LogConfigTypeFactory jtemp10;
      CommonSeps jtemp11;
      TransformInfoObjectConfigData jtemp12;
      TransformInfoData jtemp13;
      TransformTemplateFactory jtemp14;
        HashMap hashMap;
        JString storeName;
        HashMap propertiesHashMap;
        JString templateNameOverride;
        StringMaker templateNameStringBuffer;
        JString templateNameKey;
        jtemp7 = StdUtil_getInstance();
        hashMap = jtemp7.createHashMap();
        storeName = transformInfoHttpStoreInterface.getStoreName();
        propertiesHashMap = transformInfoHttpStoreInterface.getPropertiesHashMap();
        jtemp9 = TransformInfoData_getInstance();
        jtemp8 = StringUtil_getInstance();
        templateNameOverride = jtemp8.getNonNull(((JString)(propertiesHashMap.get_(jtemp9.PARTIAL))));
        jtemp10 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("TemplateNameOverride: ")), JR_ofString(templateNameOverride)), this, JR_lit("generate()"));
        }
        templateNameStringBuffer = (StringMaker { }).jinit_StringMaker_0();
        templateNameStringBuffer.append(storeName);
        templateNameStringBuffer.append(templateNameOverride);
        jtemp11 = CommonSeps_getInstance();
        templateNameStringBuffer.append(jtemp11.SPACE);
        templateNameStringBuffer.append((RootTransformInfoData_jclinit(), RootTransformInfoData_NAME));
        jtemp12 = TransformInfoObjectConfigData_getInstance();
        jtemp13 = TransformInfoData_getInstance();
        templateNameKey = JR_concat(JR_ofString(jtemp12.VARKEY), JR_ofString(jtemp13.OWNER));
        if (objectConfigDocumentString.indexOf_1(templateNameKey) != -1) {
            JObject templateInterface;
            JString selectedTemplate;
            jtemp14 = TransformTemplateFactory_getInstance();
            templateInterface = jtemp14.getInstance4(this.abeClientInformation, templateNameStringBuffer.toString(), transformInfoHttpStoreInterface.getPropertiesHashMap(), transformInfoHttpStoreInterface.getPageContext());
            selectedTemplate = ((JString)((void * (*)(void *))JR_method(templateInterface, "getName"))(templateInterface));
            hashMap.put(templateNameKey, selectedTemplate);
        }
        return hashMap;
   }
   Document generate_2(JString objectConfigDocumentString, HashMap hashMap)
   {
      LogConfigTypeFactory jtemp15;
        Replace replace;
        Document newObjectConfigDocument;
        replace = (Replace { }).jinit_Replace_1(hashMap);
        newObjectConfigDocument = DomDocumentHelper_create_1_String(replace.all(objectConfigDocumentString));
        jtemp15 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Final ObjectConfig: ")), JR_ofString(XmlDocumentHelper_toString1(newObjectConfigDocument))), this, JR_lit("generate()"));
        }
        return newObjectConfigDocument;
   }
};


void GenericStoreTransformInfoObjectConfig_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


