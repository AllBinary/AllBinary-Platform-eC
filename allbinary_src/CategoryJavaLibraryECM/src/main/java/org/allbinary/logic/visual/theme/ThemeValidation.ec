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
// package org.allbinary.logic.visual.theme
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ThemeInterface"
import "ValidationInterface"
import "DomNodeInterface"
import "CompositeTransformInfoInterface"
import "LogUtil"
import "CommonStrings"
import "TransformInfoInterface"
import "AbPath"
import "AbPathData"
import "PathUtil"
import "CssStyleValidation"
import "ThemeData"
import "StringUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "HashMap"
import "DomSearchHelper"
import "Node"
import "DomData"
import "DomNodeHelper"
import "StoreThemeCategoryInterface"
import "StoreThemeCategoryFactory"
import "CategoryFactoryInterface"
import "CategoryLoaderFactory"
import "CategoryLoaderInterface"
import "CategoryData"
import "CryptFileReader"
import "DomDocumentHelper"
import "Document"
import "StringValidationUtil"
import "AbSqlData"
import "BasicArrayListD"
import "BasicArrayList"
import "StdUtil"
import "ModDomHelper"

public class ThemeValidation : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject transformInfoInterface;
   JObject styleValidationInterface;
   JString themeName;
   JString themePreviewImageName;
   AbPath webAppAbPath;
   AbPath categoryAbPath;
   AbPath fileAbPath;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ThemeInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }

   void jfields_ThemeValidation()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   ThemeValidation jinit_ThemeValidation_3(JObject transformInfoInterface, CssStyleValidation cssStyleValidation, JString categoryThemePath)
   {
      jinit_JObject_0();
      jfields_ThemeValidation();
      {
        AbPathData pathData;
        PathUtil pathUtil;
        this.transformInfoInterface = transformInfoInterface;
        pathData = AbPathData_getInstance();
        pathUtil = PathUtil_getInstance();
        this.categoryAbPath = pathUtil.removeNameFromPath(categoryThemePath);
        this.themeName = pathData.getNameFromPath(categoryThemePath);
        this.styleValidationInterface = cssStyleValidation;
        this.init_0();
      }
      return this;
   }
   ThemeValidation jinit_ThemeValidation_2_TransformInfoInterfaceHashMap(JObject transformInfoInterface, HashMap hashMap)
   {
      ThemeData jtemp1;
      StringUtil jtemp2;
      LogConfigTypeFactory jtemp3;
      jinit_JObject_0();
      jfields_ThemeValidation();
      {
        AbPath categoryThemeAbPath;
        AbPathData pathData;
        PathUtil pathUtil;
        this.transformInfoInterface = transformInfoInterface;
        jtemp1 = ThemeData_getInstance();
        jtemp2 = StringUtil_getInstance();
        categoryThemeAbPath = (AbPath { }).jinit_AbPath_2(((JString)(hashMap.get_(jtemp1.PATH))), jtemp2.EMPTY_STRING);
        pathData = AbPathData_getInstance();
        pathUtil = PathUtil_getInstance();
        this.categoryAbPath = pathUtil.removeNameFromPath(categoryThemeAbPath.toString());
        this.themeName = pathData.getNameFromPath(categoryThemeAbPath.toString());
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("CategoryThemePath: "));
            stringBuffer.append(categoryThemeAbPath.toString());
            stringBuffer.append(JR_lit(" & CategoryPath: "));
            stringBuffer.append(this.categoryAbPath.toString());
            stringBuffer.append(JR_lit(" & ThemeName: "));
            stringBuffer.append(this.themeName);
            this.logUtil.putF(JR_lit("Http Request Constructor"), this, stringBuffer.toString());
        }
        this.init_0();
      }
      return this;
   }
   ThemeValidation jinit_ThemeValidation_2_StoreThemeCategoryInterfaceNode(JObject storeThemeCategoryInterface, Node node)
   {
      ThemeData jtemp4;
      ThemeData jtemp5;
      jinit_JObject_0();
      jfields_ThemeValidation();
      {
        Node themeNameNode;
        Node valueNode;
        Node previewImageNameNode;
        Node previewImageNameValueNode;
        this.transformInfoInterface = ((JObject)((void * (*)(void *))JR_method(storeThemeCategoryInterface, "getTransformInfoInterface"))(storeThemeCategoryInterface));
        this.categoryAbPath = ((AbPath)((void * (*)(void *))JR_method(storeThemeCategoryInterface, "getPath"))(storeThemeCategoryInterface));
        jtemp4 = ThemeData_getInstance();
        themeNameNode = DomSearchHelper_getNode(jtemp4.NAME, node.getChildNodes());
        valueNode = DomSearchHelper_getNode((DomData_jclinit(), DomData_VALUE), themeNameNode.getChildNodes());
        this.themeName = DomNodeHelper_getTextNodeValue_1(valueNode);
        jtemp5 = ThemeData_getInstance();
        previewImageNameNode = DomSearchHelper_getNode(jtemp5.PREVIEW_IMAGE_NAME, node.getChildNodes());
        previewImageNameValueNode = DomSearchHelper_getNode((DomData_jclinit(), DomData_VALUE), previewImageNameNode.getChildNodes());
        this.themePreviewImageName = DomNodeHelper_getTextNodeValue_1(previewImageNameValueNode);
        this.webAppAbPath = ((AbPath)((void * (*)(void *))JR_method(storeThemeCategoryInterface, "getWebAppPath"))(storeThemeCategoryInterface));
        this.init_1(storeThemeCategoryInterface);
      }
      return this;
   }
   void init_0()
   {
        JObject categoryFactoryInterface;
        JObject categoryLoaderInterface;
        JObject rootStoreThemeCategoryInterface;
        categoryFactoryInterface = (StoreThemeCategoryFactory { }).jinit_StoreThemeCategoryFactory_1(this.getTransformInfoInterface());
        categoryLoaderInterface = CategoryLoaderFactory_getInstance1(categoryFactoryInterface);
        rootStoreThemeCategoryInterface = ((JObject)(((JObject)((void * (*)(void *))JR_method(categoryFactoryInterface, "getRootInstance_0"))(categoryFactoryInterface))));
        this.init_1(rootStoreThemeCategoryInterface);
   }
   void init_1(JObject storeThemeCategoryInterface)
   {
      AbPath jtemp6;
      StringUtil jtemp7;
        jtemp6 = ((AbPath)((void * (*)(void *))JR_method(storeThemeCategoryInterface, "getRootFilePath"))(storeThemeCategoryInterface));
        jtemp7 = StringUtil_getInstance();
        this.fileAbPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(jtemp6.toString()), JR_ofString(this.categoryAbPath.toString())), jtemp7.EMPTY_STRING);
        this.webAppAbPath = ((AbPath)((void * (*)(void *))JR_method(storeThemeCategoryInterface, "getWebAppPath"))(storeThemeCategoryInterface));
   }
   virtual JObject getTransformInfoInterface()
   {
        return this.transformInfoInterface;
   }
   virtual JString getName()
   {
        return this.themeName;
   }
   virtual JString getPreviewImageName()
   {
        return this.themePreviewImageName;
   }
   virtual JString getPreviewImagePath()
   {
        return JR_concat(JR_ofString(this.webAppAbPath.toString()), JR_ofString(this.categoryAbPath.toString()));
   }
   virtual JString getPath()
   {
        return this.categoryAbPath.toString();
   }
   virtual CssStyleValidation getCssStyleValidation()
   {
      AbPathData jtemp8;
      CategoryData jtemp9;
      CategoryData jtemp10;
      CategoryData jtemp11;
        if (this.styleValidationInterface == null) {
            AbPath cssStyleFileAbPath;
            CryptFileReader cryptFileReader;
            Document document;
            jtemp8 = AbPathData_getInstance();
            jtemp9 = CategoryData_getInstance();
            cssStyleFileAbPath = (AbPath { }).jinit_AbPath_2(this.fileAbPath.toString(), JR_concat(JR_ofString(JR_concat(JR_ofString(this.themeName), JR_ofString(jtemp8.EXTENSION_SEP))), JR_ofString(jtemp9.UNCRYPTED_EXTENSION)));
            jtemp10 = CategoryData_getInstance();
            jtemp11 = CategoryData_getInstance();
            cryptFileReader = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp10.UNCRYPTED_EXTENSION, jtemp11.ENCRYPTED_EXTENSION);
            document = DomDocumentHelper_create_1_String(cryptFileReader.get_(cssStyleFileAbPath));
            this.styleValidationInterface = (CssStyleValidation { }).jinit_CssStyleValidation_1_Document(document);
        }
        return ((CssStyleValidation)(this.styleValidationInterface));
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp12;
      StringValidationUtil jtemp13;
      StringValidationUtil jtemp14;
      Boolean jtemp15;
      CssStyleValidation jtemp16;
      LogConfigTypeFactory jtemp17;
      LogConfigTypeFactory jtemp18;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean isValid;
            isValid = true;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.VIEW)) {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            jtemp13 = StringValidationUtil_getInstance();
            if (!jtemp13.isValidRequired(this.categoryAbPath.toString(), (AbSqlData_jclinit(), AbSqlData_MINSTRING), (AbSqlData_jclinit(), AbSqlData_MAXSTRING))) {
                isValid = false;
            }
            jtemp14 = StringValidationUtil_getInstance();
            if (!jtemp14.isValidRequired(this.themeName, (AbSqlData_jclinit(), AbSqlData_MINSTRING), (AbSqlData_jclinit(), AbSqlData_MAXSTRING))) {
                isValid = false;
            }
            jtemp16 = this.getCssStyleValidation();
            jtemp15 = jtemp16.isValid();
            if (!jtemp15.booleanValue()) {
                isValid = false;
            }
            jtemp17 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("End: ")), JR_ofObject(isValid)), this, this.commonStrings.IS_VALID);
            }
            { Boolean jreturnValue = isValid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to validate form"), this, this.commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString validationInfo()
   {
      LogConfigTypeFactory jtemp19;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Theme Validation Error"));
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Validating Form");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
   virtual JObject getKey()
   {
        return ((JObject)(this.getName()));
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        vector.add(this.getName());
        vector.add(this.getPath());
        vector.add(this.getPreviewImageName());
        vector.add(this.getPreviewImagePath());
        return vector;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp20;
        ThemeData themeData;
        HashMap hashMap;
        themeData = ThemeData_getInstance();
        jtemp20 = StdUtil_getInstance();
        hashMap = jtemp20.createHashMap();
        hashMap.put(themeData.NAME, this.getName());
        hashMap.put(themeData.PATH, this.getPath());
        hashMap.put(themeData.PREVIEW_IMAGE_NAME, this.getPreviewImageName());
        hashMap.put(themeData.PREVIEW_IMAGE_PATH, this.getPreviewImagePath());
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      ThemeData jtemp21;
        Node node;
        JObject domNodeInterface;
        jtemp21 = ThemeData_getInstance();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, jtemp21.NAME, this.toHashMap());
        domNodeInterface = ((JObject)(this.getCssStyleValidation()));
        node.appendChild(((Node)((void * (*)(void *, void *))JR_method(domNodeInterface, "toXmlNode"))(domNodeInterface, document)));
        return node;
   }
};


void ThemeValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


