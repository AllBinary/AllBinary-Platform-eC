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
// package org.allbinary.logic.visual.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformInfoInterface"
import "LogUtil"
import "CommonStrings"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "TransformInfoObjectConfigInterface"
import "StringUtil"
import "TransformInfoData"
import "StringValidationUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "StoreFrontData"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "AbPathData"
import "AbPath"
import "CryptFileReader"
import "TransformInfoObjectData"
import "OutputTypeData"
import "TransformInfoObjectConfig"
import "TransformInfoTemplateData"
import "TransformInfoDataData"
import "HashMap"
import "CommonSeps"
import "TransformInfoObjectConfigAndManipulatorFactory"
import "DomDocumentHelper"
import "Document"
import "AbFilePath"
import "XmlDocumentHelper"
import "StdUtil"
import "Encoder"
import "Calendar"
import "EntryData"
import "BasicArrayListD"
import "BasicArrayList"

public class TransformInfo : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject abeClientInformation;
   bool isChild;
   JString name;
   JString storeName;
   JString objectFileName;
   JObject anyType;
   JString objectConfigFileName;
   JObject objectConfigInterface;
   JString template;
   JString templateFileName;
   JString dataFileName;
   JString data;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInfoInterface") || !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }

   void jfields_TransformInfo()
   {
      StringUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
    this.isChild = false;
    jtemp1 = StringUtil_getInstance();
    this.data = jtemp1.EMPTY_STRING;
   }
   TransformInfo jinit_TransformInfo_0()
   {
      jinit_JObject_0();
      jfields_TransformInfo();
      {
      }
      return this;
   }
   TransformInfo jinit_TransformInfo_1(JString name)
   {
      jinit_JObject_0();
      jfields_TransformInfo();
      {
        this.setName(name);
      }
      return this;
   }
   TransformInfo jinit_TransformInfo_5(JString name, JString objectFileName, JString objectConfigFileName, JString templateFileName, JString dataFileName)
   {
      jinit_JObject_0();
      jfields_TransformInfo();
      {
        this.setName(name);
        this.setObjectFile(objectFileName);
        this.setObjectConfigFile(objectConfigFileName);
        this.setTemplateFile(templateFileName);
        this.setDataFile(dataFileName);
      }
      return this;
   }
   virtual void override(HashMap hashMap)
   {
      LogConfigTypeFactory jtemp2;
      StoreFrontData jtemp3;
      FREEBLISKET_PATH_GLOBALS jtemp4;
      AbPathData jtemp5;
      StringUtil jtemp6;
      LogConfigTypeFactory jtemp7;
      CryptFileReader jtemp8;
      TransformInfoObjectData jtemp9;
      TransformInfoObjectData jtemp10;
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
      OutputTypeData jtemp13;
      JObject jtemp14;
      LogConfigTypeFactory jtemp15;
      CryptFileReader jtemp16;
      TransformInfoTemplateData jtemp17;
      TransformInfoTemplateData jtemp18;
      LogConfigTypeFactory jtemp19;
      CryptFileReader jtemp20;
      TransformInfoDataData jtemp21;
      TransformInfoDataData jtemp22;
      LogConfigTypeFactory jtemp23;
      AbPath jtemp24;
      LogConfigTypeFactory jtemp25;
        TransformInfoData transformInfoData;
        StringValidationUtil stringValidationUtil;
        JString aName;
        JString aStoreName;
        JString aObjectFileName;
        StringMaker stringBuffer;
        AbPath fileAbPath;
        JString aObject;
        JString objectConfigFileName;
        JString type;
        JString aTemplateFileName;
        JString aTemplate;
        JString aDataFileName;
        JString aData;
        transformInfoData = TransformInfoData_getInstance();
        stringValidationUtil = StringValidationUtil_getInstance();
        aName = ((JString)(hashMap.get_(transformInfoData.NAME)));
        if (!stringValidationUtil.isEmpty(aName)) {
            this.name = aName;
        }
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("TransformInfo properties overridden for: "));
            stringBuffer.append(this.getName());
            stringBuffer.append(JR_lit("\n properties: "));
            stringBuffer.append(hashMap.toString());
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("override(HashMap hashMap)"));
        }
        jtemp3 = StoreFrontData_getInstance();
        aStoreName = ((JString)(hashMap.get_(jtemp3.NAME)));
        if (!stringValidationUtil.isEmpty(aStoreName)) {
            this.storeName = aStoreName;
        }
        aObjectFileName = ((JString)(hashMap.get_(transformInfoData.OBJECTFILENAME)));
        if (!stringValidationUtil.isEmpty(aObjectFileName)) {
            this.objectFileName = aObjectFileName;
        }
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(URLGLOBALS_getMainPath());
        jtemp4 = FREEBLISKET_PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp4.XSLPATH);
        stringBuffer.append(this.storeName);
        jtemp5 = AbPathData_getInstance();
        stringBuffer.append(jtemp5.SEPARATOR);
        jtemp6 = StringUtil_getInstance();
        fileAbPath = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp6.EMPTY_STRING);
        aObject = ((JString)(hashMap.get_(transformInfoData.OBJECT)));
        if (!stringValidationUtil.isEmpty(aObject)) {
            JString fileDataString;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("TransformInfo override view Object for: ")), JR_ofString(this.getName())), this, JR_lit("override(HashMap hashMap)"));
            }
            jtemp9 = TransformInfoObjectData_getInstance();
            jtemp10 = TransformInfoObjectData_getInstance();
            jtemp8 = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp9.UNCRYPTED_EXTENSION, jtemp10.ENCRYPTED_EXTENSION);
            fileDataString = jtemp8.get_((AbPath { }).jinit_AbPath_2(fileAbPath.toString(), aObject));
            if (fileDataString != null) {
                this.anyType = fileDataString;
            }
        }
        if (!stringValidationUtil.isEmpty(((JString)(hashMap.get_(transformInfoData.OBJECTCONFIG))))) {
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("TransformInfo override ObjectConfig for: ")), JR_ofString(this.getName())), this, JR_lit("override(HashMap hashMap)"));
            }
            this.setObjectConfig(((JString)(hashMap.get_(transformInfoData.OBJECTCONFIG))));
        }
        objectConfigFileName = ((JString)(hashMap.get_(transformInfoData.OBJECTCONFIGFILENAME)));
        if (!stringValidationUtil.isEmpty(objectConfigFileName)) {
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("TransformInfo override ObjectConfig File for: ")), JR_ofString(this.getName())), this, JR_lit("override(HashMap hashMap)"));
            }
            this.setObjectConfigFile(objectConfigFileName);
        }
        jtemp13 = OutputTypeData_getInstance();
        type = ((JString)(hashMap.get_(jtemp13.NAME)));
        if (!stringValidationUtil.isEmpty(type)) {
            if (this.getObjectConfigInterface() == null) {
                this.setObjectConfigInterface((TransformInfoObjectConfig { }).jinit_TransformInfoObjectConfig_1(this));
            }
            jtemp14 = this.getObjectConfigInterface();
            ((void (*)(void *, void *))JR_method(jtemp14, "setOutputTypeName"))(jtemp14, type);
        }
        aTemplateFileName = ((JString)(hashMap.get_(transformInfoData.TEMPLATEFILENAME)));
        if (!stringValidationUtil.isEmpty(aTemplateFileName)) {
            this.templateFileName = aTemplateFileName;
        }
        aTemplate = ((JString)(hashMap.get_(transformInfoData.TEMPLATE)));
        if (!stringValidationUtil.isEmpty(aTemplate)) {
            JString fileDataString;
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("TransformInfo override Template for: ")), JR_ofString(this.getName())), this, JR_lit("override(HashMap hashMap)"));
            }
            jtemp17 = TransformInfoTemplateData_getInstance();
            jtemp18 = TransformInfoTemplateData_getInstance();
            jtemp16 = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp17.UNCRYPTED_EXTENSION, jtemp18.ENCRYPTED_EXTENSION);
            fileDataString = jtemp16.get_((AbPath { }).jinit_AbPath_2(fileAbPath.toString(), aTemplate));
            if (!stringValidationUtil.isEmpty(fileDataString)) {
                this.template = fileDataString;
            }
        }
        aDataFileName = ((JString)(hashMap.get_(transformInfoData.DATAFILENAME)));
        if (!stringValidationUtil.isEmpty(aDataFileName)) {
            this.dataFileName = aDataFileName;
        }
        aData = ((JString)(hashMap.get_(transformInfoData.DATA)));
        if (!stringValidationUtil.isEmpty(aData)) {
            JString fileDataString;
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("TransformInfo override Data for: ")), JR_ofString(this.getName())), this, JR_lit("override(HashMap hashMap)"));
            }
            jtemp21 = TransformInfoDataData_getInstance();
            jtemp22 = TransformInfoDataData_getInstance();
            jtemp20 = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp21.UNCRYPTED_EXTENSION, jtemp22.ENCRYPTED_EXTENSION);
            fileDataString = jtemp20.get_((AbPath { }).jinit_AbPath_2(fileAbPath.toString(), aData));
            if (!stringValidationUtil.isEmpty(fileDataString)) {
                this.data = fileDataString;
            }
        }
        jtemp23 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.VIEW)) {
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Name: "));
            stringBuffer.append(aName);
            stringBuffer.append(JR_lit("\nTemp Object File: "));
            stringBuffer.append(aObject);
            stringBuffer.append(JR_lit("\nTemp Object Config File: "));
            jtemp24 = this.getObjectConfigFilePath();
            stringBuffer.append(jtemp24.toString());
            stringBuffer.append(JR_lit("\nTemp Template File: "));
            stringBuffer.append(aTemplate);
            stringBuffer.append(JR_lit("\nTemp Data File: "));
            stringBuffer.append(aData);
            stringBuffer.append(JR_lit("\nStore Name: "));
            stringBuffer.append(aStoreName);
            stringBuffer.append(JR_lit("\nObjectFile: "));
            stringBuffer.append(this.getObjectFile());
            stringBuffer.append(JR_lit("->TransformInfo"));
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("TransformInfoInterface(HashMap)"));
        }
        jtemp25 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp25.TAGHELPERFACTORY)) {
            this.logUtil.putF(this.log(), this, JR_lit("override"));
        }
   }
   virtual JString log()
   {
      CommonSeps jtemp26;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Name: "));
        stringBuffer.append(this.name);
        stringBuffer.append(JR_lit("\nObject File: "));
        stringBuffer.append(this.objectFileName);
        stringBuffer.append(JR_lit("\nObject Config File Path: "));
        stringBuffer.append(this.getObjectConfigFile());
        stringBuffer.append(JR_lit("\nTemplate File: "));
        stringBuffer.append(this.templateFileName);
        stringBuffer.append(JR_lit("\nData File: "));
        stringBuffer.append(this.dataFileName);
        stringBuffer.append(JR_lit("\nStore Name: "));
        stringBuffer.append(this.storeName);
        jtemp26 = CommonSeps_getInstance();
        stringBuffer.append(jtemp26.NEW_LINE);
        stringBuffer.append(this.getObjectFile());
        stringBuffer.append(JR_lit("->TransformInfo"));
        stringBuffer.append(JR_lit("TransformInfoInterface(HashMap)"));
        return stringBuffer.toString();
   }
   virtual void setName(JString value)
   {
        this.name = value;
   }
   virtual void setStoreName(JString value)
   {
        this.storeName = value;
   }
   virtual JString getStoreName()
   {
        return this.storeName;
   }
   virtual void setObject(JObject anyType)
   {
        this.anyType = anyType;
   }
   virtual void setObjectFile(JString value)
   {
        this.objectFileName = value;
   }
   virtual void setTemplate(JString value)
   {
        this.template = value;
   }
   virtual void setTemplateFile(JString value)
   {
        this.templateFileName = value;
   }
   virtual void setObjectConfigFileName(JString value)
   {
        this.objectConfigFileName = value;
   }
   virtual void setObjectConfigFile(JString value)
   {
      TransformInfoObjectConfigAndManipulatorFactory jtemp27;
        this.objectConfigFileName = value;
        jtemp27 = TransformInfoObjectConfigAndManipulatorFactory_getInstance();
        this.setObjectConfigInterface(jtemp27.getInstance3(this.abeClientInformation, this, this.getObjectConfigFilePath()));
   }
   virtual void setObjectConfig(JString value)
   {
      TransformInfoObjectConfigAndManipulatorFactory jtemp28;
        Document document;
        document = DomDocumentHelper_create_1_String(value);
        jtemp28 = TransformInfoObjectConfigAndManipulatorFactory_getInstance();
        this.setObjectConfigInterface(jtemp28.getInstance3(this.abeClientInformation, this, document));
   }
   virtual void setDataFile(JString value)
   {
        this.dataFileName = value;
   }
   virtual void setData(JString value)
   {
        this.data = value;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JObject getObject()
   {
        return this.anyType;
   }
   virtual JString getObjectFile()
   {
        return this.objectFileName;
   }
   virtual JString getTemplate()
   {
        return this.template;
   }
   virtual JString getTemplateFile()
   {
        return this.templateFileName;
   }
   virtual AbPath getTemplateFilePath()
   {
        return (AbFilePath { }).jinit_AbFilePath_1(this.getTemplateFile());
   }
   virtual AbPath getObjectConfigFilePath()
   {
        return (AbFilePath { }).jinit_AbFilePath_1(this.getObjectConfigFile());
   }
   virtual AbPath getDataFilePath()
   {
        return (AbFilePath { }).jinit_AbFilePath_1(this.getDataFile());
   }
   virtual JString getObjectConfigFile()
   {
        return this.objectConfigFileName;
   }
   JString getData()
   {
      CryptFileReader jtemp29;
      TransformInfoDataData jtemp30;
      TransformInfoDataData jtemp31;
      LogConfigTypeFactory jtemp32;
      LogConfigTypeFactory jtemp33;
      LogConfigTypeFactory jtemp34;
      AbPath jtemp35;
      LogConfigTypeFactory jtemp36;
      LogConfigTypeFactory jtemp37;
      LogConfigTypeFactory jtemp38;
        StringValidationUtil stringValidationUtil;
        JString dataFileString;
        stringValidationUtil = StringValidationUtil_getInstance();
        dataFileString = this.getDataFile();
        if (!stringValidationUtil.isEmpty(dataFileString)) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                JString fileData;
                jtemp30 = TransformInfoDataData_getInstance();
                jtemp31 = TransformInfoDataData_getInstance();
                jtemp29 = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp30.UNCRYPTED_EXTENSION, jtemp31.ENCRYPTED_EXTENSION);
                fileData = jtemp29.get_(this.getDataFilePath());
                if (!stringValidationUtil.isEmpty(this.data)) {
                    jtemp32 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp32.VIEW)) {
                        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Data File overriding existing data: ")), JR_ofObject(this.getDataFilePath())), this, JR_lit("getData()"));
                    }
                }
                this.data = fileData;
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                jtemp33 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp33.VIEWERROR)) {
                    this.logUtil.put(JR_concat(JR_ofString(JR_lit("Could Not Load Data from: ")), JR_ofObject(this.getDataFile())), this, JR_lit("getData()"), e);
                }
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
        }
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            if (!stringValidationUtil.isEmpty(this.data)) {
                jtemp37 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp37.VIEWERROR)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Data: ")), JR_ofString(XmlDocumentHelper_toString1(DomDocumentHelper_create_1_String(this.data)))), this, JR_lit("getData()"));
                }
            } else {
                jtemp34 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp34.VIEWERROR)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("Name: "));
                    stringBuffer.append(this.name);
                    stringBuffer.append(JR_lit("\nEmpty Data For: "));
                    stringBuffer.append(dataFileString);
                    stringBuffer.append(JR_lit("\nPath: "));
                    jtemp35 = this.getDataFilePath();
                    stringBuffer.append(jtemp35.toFileSystemString());
                    jtemp36 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp36.VIEWERROR)) {
                        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("getData()"));
                    }
                }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp38 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp38.VIEWERROR)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Could Not Preview Data: ")), JR_ofString(this.data)), this, JR_lit("getData()"), e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
        return this.data;
   }
   virtual Document getDataDocument()
   {
      LogConfigTypeFactory jtemp39;
        JString localData;
        StringValidationUtil stringValidationUtil;
        localData = this.getData();
        stringValidationUtil = StringValidationUtil_getInstance();
        if (stringValidationUtil.isEmpty(localData)) {
            jtemp39 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp39.VIEWERROR)) {
                this.logUtil.putF(JR_lit("No Data So Creating New Document"), this, JR_lit("getDataDocument()"));
            }
            return DomDocumentHelper_create_0();
        } else {
            Document document;
            document = DomDocumentHelper_create_1_String(localData);
            return document;
        }
   }
   virtual JString getDataFile()
   {
        return this.dataFileName;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp40;
      StoreFrontData jtemp41;
      JString jtemp42;
      JObject jtemp43;
      Long jtemp44;
      EntryData jtemp45;
        TransformInfoData transformInfoData;
        HashMap hashMap;
        Calendar calendar;
        JString time;
        transformInfoData = TransformInfoData_getInstance();
        jtemp40 = StdUtil_getInstance();
        hashMap = jtemp40.createHashMap();
        hashMap.put(transformInfoData.NAME, this.name);
        jtemp41 = StoreFrontData_getInstance();
        hashMap.put(jtemp41.NAME, this.storeName);
        hashMap.put(transformInfoData.OBJECTFILENAME, this.objectFileName);
        hashMap.put(transformInfoData.OBJECT, this.anyType);
        hashMap.put(transformInfoData.OBJECTCONFIGFILENAME, this.getObjectConfigFile());
        jtemp43 = this.getObjectConfigInterface();
        jtemp42 = ((JString)((void * (*)(void *))JR_method(jtemp43, "toString"))(jtemp43));
        hashMap.put(transformInfoData.OBJECTCONFIG, Encoder_encode(jtemp42.getBytes()));
        hashMap.put(transformInfoData.TEMPLATEFILENAME, this.templateFileName);
        hashMap.put(transformInfoData.TEMPLATE, this.template);
        hashMap.put(transformInfoData.DATAFILENAME, this.dataFileName);
        hashMap.put(transformInfoData.DATA, Encoder_encode(this.data.getBytes()));
        calendar = Calendar_getInstance();
        jtemp44 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp44.toString());
        jtemp45 = EntryData_getInstance();
        hashMap.put(jtemp45.LASTMODIFIED, time);
        return hashMap;
   }
   virtual BasicArrayList toVector()
   {
      JString jtemp46;
      JObject jtemp47;
      Long jtemp48;
        BasicArrayList vector;
        Calendar calendar;
        JString time;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        vector.add(this.name);
        vector.add(this.storeName);
        vector.add(this.objectFileName);
        vector.add(this.anyType);
        vector.add(this.getObjectConfigFile());
        jtemp47 = this.getObjectConfigInterface();
        jtemp46 = ((JString)((void * (*)(void *))JR_method(jtemp47, "toString"))(jtemp47));
        vector.add(Encoder_encode(jtemp46.getBytes()));
        vector.add(this.templateFileName);
        vector.add(this.template);
        vector.add(this.dataFileName);
        vector.add(Encoder_encode(this.data.getBytes()));
        calendar = Calendar_getInstance();
        jtemp48 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp48.toString());
        vector.add(time);
        vector.add(time);
        return vector;
   }
   virtual JObject getKey()
   {
        return ((JObject)(this.getName()));
   }
   virtual void setChild()
   {
        this.isChild = true;
   }
   virtual bool isChild()
   {
        return this.isChild;
   }
   virtual JObject getObjectConfigInterface()
   {
        return this.objectConfigInterface;
   }
   virtual void setObjectConfigInterface(JObject objectConfigInterface)
   {
        this.objectConfigInterface = objectConfigInterface;
   }
};


void TransformInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


