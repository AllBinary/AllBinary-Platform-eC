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
// package views.business.context.modules.storefront.customizer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoEntityBuilder"
import "TransformInfoEntity"
import "TransformInfoHttpInterface"
import "TransformInfoInterface"
import "BasicArrayList"
import "TransformInfoObjectConfigInterface"
import "DomDocumentHelper"
import "Document"
import "XmlDocumentHelper"
import "StringMaker"
import "TransformInfo"
import "DomNodeInterface"

public class CustomizerUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_CustomizerUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CustomizerUtil jinit_CustomizerUtil_0()
   {
      jinit_JObject_0();
      jfields_CustomizerUtil();
      {
      }
      return this;
   }
   virtual JObject getTransformInfoInterfaceToCustomize(JObject customizerTransformInfoInterface, JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
        TransformInfoEntity transformInfoEntityInterface;
        JString viewName;
        JObject httpTransformInfoInterface;
        JObject customizedTransformInfoInterface;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(customizerTransformInfoInterface, "getName"))(customizerTransformInfoInterface)))), this, JR_lit("getTransformInfoInterfaceToCustomize()"));
        }
        transformInfoEntityInterface = TransformInfoEntityBuilder_getInstance();
        viewName = ((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface));
        httpTransformInfoInterface = ((JObject)(customizerTransformInfoInterface));
        customizedTransformInfoInterface = transformInfoEntityInterface.get_(viewName, ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface)), ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface)));
        return customizedTransformInfoInterface;
   }
   virtual BasicArrayList getTransformInfoObjectConfigComponentNodesToCustomize(JObject customizerTransformInfoInterface, JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp2;
        TransformInfoEntity transformInfoEntityInterface;
        JString viewName;
        JObject httpTransformInfoInterface;
        JObject customizedTransformInfoInterface;
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(customizerTransformInfoInterface, "getName"))(customizerTransformInfoInterface)))), this, JR_lit("getTransformInfoObjectConfigComponentNodesToCustomize()"));
        }
        transformInfoEntityInterface = TransformInfoEntityBuilder_getInstance();
        viewName = ((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface));
        httpTransformInfoInterface = ((JObject)(customizerTransformInfoInterface));
        customizedTransformInfoInterface = transformInfoEntityInterface.get_(viewName, ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface)), ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface)));
        return this.getTransformInfoObjectConfigComponentNodes(customizedTransformInfoInterface);
   }
   virtual BasicArrayList getTransformInfoObjectConfigComponentNodes(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp3;
        JObject transformInfoObjectConfigInterface;
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, JR_lit("getTransformInfoObjectConfigComponentNodes()"));
        }
        transformInfoObjectConfigInterface = ((JObject)((void * (*)(void *))JR_method(transformInfoInterface, "getObjectConfigInterface"))(transformInfoInterface));
        return ((BasicArrayList)((void * (*)(void *))JR_method(transformInfoObjectConfigInterface, "getTransforms"))(transformInfoObjectConfigInterface));
   }
   virtual BasicArrayList getTransformInfoObjectConfigGroupComponentNodes(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp4;
        JObject transformInfoObjectConfigInterface;
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, JR_lit("getTransformInfoObjectConfigComponentNodes()"));
        }
        transformInfoObjectConfigInterface = ((JObject)((void * (*)(void *))JR_method(transformInfoInterface, "getObjectConfigInterface"))(transformInfoInterface));
        return ((BasicArrayList)((void * (*)(void *))JR_method(transformInfoObjectConfigInterface, "getGroupTransforms"))(transformInfoObjectConfigInterface));
   }
   virtual void insert(JObject transformInfoInterface, JObject domNodeInterface)
   {
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
      AbPath jtemp10;
      LogConfigTypeFactory jtemp11;
        TransformInfoEntity transformInfoEntityInterface;
        BasicArrayList allViewsToBeModified;
        Document document;
        JString documentString;
        StringMaker stringBuffer;
        int size;
        jtemp5 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, JR_lit("insert()"));
        }
        transformInfoEntityInterface = TransformInfoEntityBuilder_getInstance();
        allViewsToBeModified = this.getTransformInfoObjectConfigGroupComponentNodes(transformInfoInterface);
        document = DomDocumentHelper_create_0();
        document.appendChild(((Node)((void * (*)(void *, void *))JR_method(domNodeInterface, "toXmlNode"))(domNodeInterface, document)));
        documentString = XmlDocumentHelper_toString1(document);
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp6 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEW)) {
            stringBuffer.append(JR_lit("Total Views For Modification: "));
            stringBuffer.appendint(allViewsToBeModified.size());
            stringBuffer.append(JR_lit(" New Xml/Data: "));
            stringBuffer.append(documentString);
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("insert()"));
        }
        ((void (*)(void *, void *))JR_method(transformInfoInterface, "setData"))(transformInfoInterface, documentString);
        size = allViewsToBeModified.size();
        { int index; for (index = 0; index < size; index++) {
            TransformInfo transformInfo;
            JString viewNameOfViewToBeModified;
            JObject httpTransformInfoInterface;
            JObject specifiedTransformInfoInterface;
            transformInfo = ((TransformInfo)(allViewsToBeModified.get_(index)));
            viewNameOfViewToBeModified = transformInfo.getName();
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEW)) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)));
                stringBuffer.append(JR_lit(" is modifying view: "));
                stringBuffer.append(viewNameOfViewToBeModified);
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("insert()"));
            }
            httpTransformInfoInterface = ((JObject)(transformInfoInterface));
            specifiedTransformInfoInterface = transformInfoEntityInterface.get_(viewNameOfViewToBeModified, ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface)), ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface)));
            if (specifiedTransformInfoInterface == null) {
                jtemp11 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.VIEW)) {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)));
                    stringBuffer.append(JR_lit(" is unable to add data to view: "));
                    stringBuffer.append(viewNameOfViewToBeModified);
                    stringBuffer.append(JR_lit(" since it does not exist"));
                    this.logUtil.putF(stringBuffer.toString(), this, JR_lit("insert()"));
                }
            } else {
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEW)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface))), JR_ofString(JR_lit(" is adding data to view: ")))), JR_ofString(viewNameOfViewToBeModified)), this, JR_lit("insert()"));
                }
                jtemp9 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.VIEW)) {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append(viewNameOfViewToBeModified);
                    stringBuffer.append(JR_lit(" is changing data in "));
                    jtemp10 = ((AbPath)((void * (*)(void *))JR_method(specifiedTransformInfoInterface, "getDataFilePath"))(specifiedTransformInfoInterface));
                    stringBuffer.append(jtemp10.toString());
                    stringBuffer.append(JR_lit(" to the following data:\n"));
                    stringBuffer.append(documentString);
                    this.logUtil.putF(stringBuffer.toString(), this, JR_lit("insert()"));
                }
                this.write(specifiedTransformInfoInterface, documentString);
            }
        } }
   }
   virtual void write(JObject specifiedTransformInfoInterface, JString documentString)
   {
      LogConfigTypeFactory jtemp12;
        TransformInfoEntity transformInfoEntityInterface;
        jtemp12 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(specifiedTransformInfoInterface, "getName"))(specifiedTransformInfoInterface)))), this, JR_lit("write()"));
        }
        transformInfoEntityInterface = TransformInfoEntityBuilder_getInstance();
        ((void (*)(void *, void *))JR_method(specifiedTransformInfoInterface, "setData"))(specifiedTransformInfoInterface, documentString);
        transformInfoEntityInterface.update(((HashMap)((void * (*)(void *))JR_method(specifiedTransformInfoInterface, "toHashMap"))(specifiedTransformInfoInterface)));
   }
   virtual Document getViewDataForComponentsInObjectConfig(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp13;
        JObject transformInfoObjectConfigInterface;
        BasicArrayList allViewsToBeModified;
        TransformInfoEntity transformInfoEntityInterface;
        int size;
        jtemp13 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, JR_lit("getViewDataForComponentsInObjectConfig()"));
        }
        transformInfoObjectConfigInterface = ((JObject)((void * (*)(void *))JR_method(transformInfoInterface, "getObjectConfigInterface"))(transformInfoInterface));
        allViewsToBeModified = ((BasicArrayList)((void * (*)(void *))JR_method(transformInfoObjectConfigInterface, "getGroupTransforms"))(transformInfoObjectConfigInterface));
        transformInfoEntityInterface = TransformInfoEntityBuilder_getInstance();
        size = allViewsToBeModified.size();
        { int index; for (index = 0; index < size; index++) {
            TransformInfo nextTransformInfoInterface;
            JString viewNameOfViewToBeModified;
            JObject httpTransformInfoInterface;
            JObject specifiedTransformInfoInterface;
            nextTransformInfoInterface = ((TransformInfo)(allViewsToBeModified.get_(index)));
            viewNameOfViewToBeModified = nextTransformInfoInterface.getName();
            httpTransformInfoInterface = ((JObject)(transformInfoInterface));
            specifiedTransformInfoInterface = transformInfoEntityInterface.get_(viewNameOfViewToBeModified, ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface)), ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface)));
            return ((Document)((void * (*)(void *))JR_method(specifiedTransformInfoInterface, "getDataDocument"))(specifiedTransformInfoInterface));
        } }
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Components Specified in ObjectConfig")));
   }
};

CustomizerUtil CustomizerUtil_instance;

void CustomizerUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CustomizerUtil_instance = (CustomizerUtil { }).jinit_CustomizerUtil_0();
}

CustomizerUtil CustomizerUtil_getInstance()
{
        return (CustomizerUtil_jclinit(), CustomizerUtil_instance);
}


