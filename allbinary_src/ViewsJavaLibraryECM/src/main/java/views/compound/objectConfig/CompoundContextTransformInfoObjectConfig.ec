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
// package views.compound.objectConfig
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GenericStoreTransformInfoObjectConfig"
import "LogUtil"
import "AbeClientInformationInterface"
import "TransformInfoInterface"
import "Document"
import "TransformInfoHttpInterface"
import "StringUtil"
import "TransformInfoData"
import "StringMaker"
import "CommonSeps"
import "RootTransformInfoData"
import "TransformFactory"
import "TransformInterface"
import "BasicArrayList"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoDomNode"
import "DocumentToNode"
import "Replace"
import "ByteArrayInputStream"
import "InputStream"

public class CompoundContextTransformInfoObjectConfig : GenericStoreTransformInfoObjectConfig
{
public:
   LogUtil logUtil;

   void jfields_CompoundContextTransformInfoObjectConfig()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CompoundContextTransformInfoObjectConfig jinit_CompoundContextTransformInfoObjectConfig_2(JObject abeClientInformation, JObject transformInfoInterface)
   {
      {
        jinit_GenericStoreTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface);
        jfields_CompoundContextTransformInfoObjectConfig();
      }
      return this;
   }
   CompoundContextTransformInfoObjectConfig jinit_CompoundContextTransformInfoObjectConfig_3(JObject abeClientInformation, JObject transformInfoInterface, Document document)
   {
      {
        jinit_GenericStoreTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document);
        jfields_CompoundContextTransformInfoObjectConfig();
        this.setDocument(this.generate_1(this.toXmlDoc()));
      }
      return this;
   }
   CompoundContextTransformInfoObjectConfig jinit_CompoundContextTransformInfoObjectConfig_4(JObject abeClientInformation, JObject transformInfoInterface, JString name, JString type)
   {
      {
        jinit_GenericStoreTransformInfoObjectConfig_4(abeClientInformation, transformInfoInterface, name, type);
        jfields_CompoundContextTransformInfoObjectConfig();
        this.setDocument(this.generate_1(this.toXmlDoc()));
      }
      return this;
   }
   virtual JString get_()
   {
      JObject jtemp1;
      StringUtil jtemp2;
      HashMap jtemp3;
      TransformInfoData jtemp4;
      CommonSeps jtemp5;
      TransformFactory jtemp6;
      LogConfigTypeFactory jtemp7;
      TransformFactory jtemp8;
      JObject jtemp9;
      LogConfigTypeFactory jtemp10;
      LogConfigTypeFactory jtemp11;
        JString storeName;
        JObject httpTransformInfoInterface;
        JString templateNameOverride;
        StringMaker stringBuffer;
        JObject rootComponentInterface;
        BasicArrayList viewVector;
        JString rootView;
        JString startXMLHeader;
        JString endXMLHeader;
        int size;
        jtemp1 = this.getTransformInfoInterface();
        storeName = ((JString)((void * (*)(void *))JR_method(jtemp1, "getStoreName"))(jtemp1));
        httpTransformInfoInterface = ((JObject)(this.getTransformInfoInterface()));
        jtemp4 = TransformInfoData_getInstance();
        jtemp3 = ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface));
        jtemp2 = StringUtil_getInstance();
        templateNameOverride = jtemp2.getNonNull(((JString)(jtemp3.get_(jtemp4.PARTIAL))));
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(storeName);
        stringBuffer.append(templateNameOverride);
        jtemp5 = CommonSeps_getInstance();
        stringBuffer.append(jtemp5.SPACE);
        stringBuffer.append((RootTransformInfoData_jclinit(), RootTransformInfoData_NAME));
        jtemp6 = TransformFactory_getInstance();
        rootComponentInterface = jtemp6.getInstance3(this.abeClientInformation, stringBuffer.toString(), this.getTransformInfoInterface());
        viewVector = this.getTransformDomNodes_0();
        jtemp7 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Root View Called with: ")), JR_ofInt(viewVector.size())), this, JR_lit("get(transformInfoInterface)"));
        }
        rootView = ((JString)((void * (*)(void *))JR_method(rootComponentInterface, "view"))(rootComponentInterface));
        startXMLHeader = JR_lit("<xsl:text disable-output-escaping=\"yes\" ><![CDATA[");
        endXMLHeader = JR_lit("]]></xsl:text>");
        size = viewVector.size();
        { int index; for (index = 0; index < size; index++) {
            TransformInfoDomNode objectConfigTransformInfoDomNode;
            JString templateKey;
            JObject componentInterface;
            JString replacementViewString;
            JString templateValue;
            Replace replace;
            objectConfigTransformInfoDomNode = ((TransformInfoDomNode)(viewVector.get_(index)));
            templateKey = objectConfigTransformInfoDomNode.getReplaceKey();
            jtemp9 = objectConfigTransformInfoDomNode.getTransformInfoInterface();
            jtemp8 = TransformFactory_getInstance();
            componentInterface = jtemp8.getInstance3(this.abeClientInformation, ((JString)((void * (*)(void *))JR_method(jtemp9, "getName"))(jtemp9)), this.getTransformInfoInterface());
            replacementViewString = ((JString)((void * (*)(void *))JR_method(componentInterface, "view"))(componentInterface));
            replacementViewString = DocumentToNode_convertDocumentToNodeString(replacementViewString);
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(startXMLHeader);
            stringBuffer.append(replacementViewString);
            stringBuffer.append(endXMLHeader);
            templateValue = stringBuffer.toString();
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.VIEW)) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(JR_lit("Replacing: "));
                stringBuffer.append(templateKey);
                stringBuffer.append(JR_lit(" with "));
                stringBuffer.append(templateValue);
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("get()"));
            }
            replace = (Replace { }).jinit_Replace_2_StringString(templateKey, templateValue);
            rootView = replace.all(rootView);
        } }
        jtemp11 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("End: Result of a compound view: ")), JR_ofString(rootView)), this, JR_lit("get()"));
        }
        return rootView;
   }
   virtual InputStream createInputStream()
   {
      JString jtemp12;
      LogConfigTypeFactory jtemp13;
      JString jtemp14;
        char * completeTemplateViewBytes;
        ByteArrayInputStream bais;
        jtemp12 = this.get_();
        completeTemplateViewBytes = jtemp12.getBytes();
        bais = (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(completeTemplateViewBytes));
        jtemp13 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.VIEW)) {
            jtemp14 = JString_fromBytes((void *)(completeTemplateViewBytes), 0, JR_len((void *)(completeTemplateViewBytes)));
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Template: ")), JR_ofString(jtemp14.toString())), this, JR_lit("createInputStream()"));
        }
        return bais;
   }
};


void CompoundContextTransformInfoObjectConfig_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


