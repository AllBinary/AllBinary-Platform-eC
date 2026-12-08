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
// package org.allbinary.business.context.modules.storefront
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StoreFrontInterface"
import "LogUtil"
import "CommonStrings"
import "Directory"
import "StringUtil"
import "AbPathUtil"
import "AbPath"
import "ContextConfigurationInterface"
import "AbPathData"
import "ContextConfiguration"
import "RequestParams"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "ContextConfigurationInterfaceFactory"
import "HttpServletRequest"
import "StoreFrontData"
import "DomDocumentHelper"
import "Document"
import "HashMap"
import "UserData"
import "StringValidationUtil"
import "EntryData"
import "StringEscapeUtils"
import "SpecialCharacterUtil"
import "CommonSeps"
import "Replace"
import "StringMaker"
import "URLGLOBALS"
import "Tokenizer"
import "BasicArrayListD"
import "BasicArrayList"
import "FREEBLISKET_PATH_GLOBALS"
import "AbFile"
import "FileUtil"
import "ContextConfigurationDomDocumentMapping"
import "Calendar"
import "StdUtil"

public class StoreFront : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   Directory directory;
   StringUtil stringUtil;
   AbPathUtil abPathUtil;
   JString name;
   JString basketName;
   JString homeHostName;
   AbPath homeHostNamePath;
   JString hostName;
   AbPath hostNamePath;
   JString testHomeHostName;
   AbPath testHomeHostNamePath;
   JString testHostName;
   AbPath testHostNamePath;
   AbPath imagePath;
   AbPath staticPath;
   AbPath categoryPath;
   JString inventoryControl;
   JObject contextConfigurationInterface;
   JString subStores;
   JString tagLocation;
   JString packageLocation;
   JString ftp;
   AbPath ftpPath;
   JString ftpUserName;
   JString ftpPassword;
   JString testFtp;
   AbPath testFtpPath;
   JString testFtpUserName;
   JString testFtpPassword;
   JString timeCreated;
   JString lastModified;
   int MINCHAR;
   int MINSTORENAMELENGTH;
   int MAXCHAR;
   JString EMPTY_STRING;
   JString * ONE_EMPTY_STRING_ARRAY;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "StoreFrontInterface") || !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }

   void jfields_StoreFront()
   {
      StringUtil jtemp2;
      StringUtil jtemp3;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.directory = Directory_getInstance();
    this.stringUtil = StringUtil_getInstance();
    this.abPathUtil = AbPathUtil_getInstance();
    this.name = this.stringUtil.EMPTY_STRING;
    this.basketName = this.stringUtil.EMPTY_STRING;
    this.homeHostName = this.stringUtil.EMPTY_STRING;
    this.homeHostNamePath = this.abPathUtil.NO_ABPATH;
    this.hostName = this.stringUtil.EMPTY_STRING;
    this.hostNamePath = this.abPathUtil.NO_ABPATH;
    this.testHomeHostName = this.stringUtil.EMPTY_STRING;
    this.testHomeHostNamePath = this.abPathUtil.NO_ABPATH;
    this.testHostName = this.stringUtil.EMPTY_STRING;
    this.testHostNamePath = this.abPathUtil.NO_ABPATH;
    this.imagePath = this.abPathUtil.NO_ABPATH;
    this.staticPath = this.abPathUtil.NO_ABPATH;
    this.categoryPath = this.abPathUtil.NO_ABPATH;
    this.inventoryControl = this.stringUtil.EMPTY_STRING;
    this.subStores = this.stringUtil.EMPTY_STRING;
    this.tagLocation = this.stringUtil.EMPTY_STRING;
    this.packageLocation = this.stringUtil.EMPTY_STRING;
    this.ftp = this.stringUtil.EMPTY_STRING;
    this.ftpPath = this.abPathUtil.NO_ABPATH;
    this.ftpUserName = this.stringUtil.EMPTY_STRING;
    this.ftpPassword = this.stringUtil.EMPTY_STRING;
    this.testFtp = this.stringUtil.EMPTY_STRING;
    this.testFtpPath = this.abPathUtil.NO_ABPATH;
    this.testFtpUserName = this.stringUtil.EMPTY_STRING;
    this.testFtpPassword = this.stringUtil.EMPTY_STRING;
    this.timeCreated = this.stringUtil.EMPTY_STRING;
    this.lastModified = this.stringUtil.EMPTY_STRING;
    this.MINCHAR = 0;
    this.MINSTORENAMELENGTH = 1;
    this.MAXCHAR = 255;
    jtemp2 = StringUtil_getInstance();
    this.EMPTY_STRING = jtemp2.EMPTY_STRING;
    jtemp3 = StringUtil_getInstance();
    this.ONE_EMPTY_STRING_ARRAY = jtemp3.ONE_EMPTY_STRING_ARRAY;
   }
   StoreFront jinit_StoreFront_0()
   {
      jinit_JObject_0();
      jfields_StoreFront();
      {
        this.contextConfigurationInterface = (ContextConfiguration { }).jinit_ContextConfiguration_0();
      }
      return this;
   }
   StoreFront jinit_StoreFront_1_HttpServletRequest(HttpServletRequest request)
   {
      RequestParams jtemp4;
      LogConfigTypeFactory jtemp5;
      ContextConfigurationInterfaceFactory jtemp6;
      jinit_JObject_0();
      jfields_StoreFront();
      {
        jtemp4 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(request);
        this.getFormData(jtemp4.toHashMap());
        jtemp5 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.EMAILLOGGING)) {
            this.logUtil.putF(JR_lit("TWB- needs update for adding and updating context configuration - currently defaults to admin context config"), this, JR_lit("StoreFront"));
        }
        jtemp6 = ContextConfigurationInterfaceFactory_getInstance();
        this.setContextConfigurationInterface(jtemp6.getInstance1(JR_lit("Admin")));
      }
      return this;
   }
   StoreFront jinit_StoreFront_1_HashMap(HashMap hashMap)
   {
      StoreFrontData jtemp7;
      ContextConfigurationInterfaceFactory jtemp8;
      jinit_JObject_0();
      jfields_StoreFront();
      {
        JString domDocumentString;
        this.getFormData(hashMap);
        jtemp7 = StoreFrontData_getInstance();
        domDocumentString = ((JString)(hashMap.get_(jtemp7.CONFIGURATION)));
        if (domDocumentString == null) {
            Document document;
            document = DomDocumentHelper_create_1_String(domDocumentString);
            jtemp8 = ContextConfigurationInterfaceFactory_getInstance();
            this.setContextConfigurationInterface(jtemp8.getInstance1(document));
        }
      }
      return this;
   }
   bool isColumn(JString columnName)
   {
      StoreFrontData jtemp9;
        jtemp9 = StoreFrontData_getInstance();
        if (columnName.compareTo(jtemp9.NAME) == 0 || columnName.compareTo((UserData_jclinit(), UserData_MAINEMAIL)) == 0) {
            return true;
        } else {
            return false;
        }
   }
   AbPath createPath_2(JString key, HashMap hashMap)
   {
      StringUtil jtemp10;
        jtemp10 = StringUtil_getInstance();
        return (AbPath { }).jinit_AbPath_2(this.create(this.EMPTY_STRING, key, hashMap), jtemp10.EMPTY_STRING);
   }
   AbPath createPath_3(JString append, JString key, HashMap hashMap)
   {
      StringUtil jtemp11;
        jtemp11 = StringUtil_getInstance();
        return (AbPath { }).jinit_AbPath_2(this.create(append, key, hashMap), jtemp11.EMPTY_STRING);
   }
   JString get_(JString key, HashMap hashMap)
   {
        return this.create(this.EMPTY_STRING, key, hashMap);
   }
   JString create(JString append, JString key, HashMap hashMap)
   {
      StringValidationUtil jtemp12;
        JString path;
        path = ((JString)(hashMap.get_(key)));
        jtemp12 = StringValidationUtil_getInstance();
        if (jtemp12.isEmpty(path)) {
            return this.EMPTY_STRING;
        } else {
            if (this.isColumn(path)) {
                return JR_concat(JR_ofObject(((JString)(hashMap.get_(path)))), JR_ofString(append));
            } else {
                return path;
            }
        }
   }
   void getFormData(HashMap storeHashMap)
   {
      AbPathData jtemp13;
      EntryData jtemp14;
      EntryData jtemp15;
        StoreFrontData storeFrontData;
        storeFrontData = StoreFrontData_getInstance();
        this.name = ((JString)(storeHashMap.get_(storeFrontData.NAME)));
        this.basketName = ((JString)(storeHashMap.get_(storeFrontData.NAME)));
        this.homeHostName = ((JString)(storeHashMap.get_(storeFrontData.HOMEHOSTNAME)));
        this.homeHostNamePath = this.createPath_2(storeFrontData.HOMEHOSTNAMEPATH, storeHashMap);
        this.hostName = ((JString)(storeHashMap.get_(storeFrontData.HOSTNAME)));
        this.hostNamePath = this.createPath_2(storeFrontData.HOSTNAMEPATH, storeHashMap);
        this.testHomeHostName = ((JString)(storeHashMap.get_(storeFrontData.TESTHOMEHOSTNAME)));
        this.testHomeHostNamePath = this.createPath_2(storeFrontData.TESTHOMEHOSTNAMEPATH, storeHashMap);
        this.testHostName = ((JString)(storeHashMap.get_(storeFrontData.TESTHOSTNAME)));
        this.testHostNamePath = this.createPath_2(storeFrontData.TESTHOSTNAMEPATH, storeHashMap);
        this.imagePath = this.createPath_3((StoreFront_jclinit(), StoreFront_RESOURCES), storeFrontData.IMAGEPATH, storeHashMap);
        jtemp13 = AbPathData_getInstance();
        this.staticPath = this.createPath_3(JR_concat(JR_ofString(JR_lit(" Products")), JR_ofString(jtemp13.SEPARATOR)), storeFrontData.STATICPATH, storeHashMap);
        this.categoryPath = this.createPath_3((StoreFront_jclinit(), StoreFront_RESOURCES), storeFrontData.CATEGORYPATH, storeHashMap);
        this.inventoryControl = ((JString)(storeHashMap.get_(storeFrontData.INVENTORYCONTROL)));
        this.subStores = ((JString)(storeHashMap.get_(storeFrontData.SUBSTORES)));
        this.tagLocation = ((JString)(storeHashMap.get_(storeFrontData.TAGLOCATION)));
        this.packageLocation = ((JString)(storeHashMap.get_(storeFrontData.PACKAGELOCATION)));
        this.ftp = ((JString)(storeHashMap.get_(storeFrontData.FTP)));
        this.ftpPath = this.createPath_2(storeFrontData.FTPPATH, storeHashMap);
        this.ftpUserName = ((JString)(storeHashMap.get_(storeFrontData.FTPUSERNAME)));
        this.ftpPassword = ((JString)(storeHashMap.get_(storeFrontData.FTPPASSWORD)));
        this.testFtp = ((JString)(storeHashMap.get_(storeFrontData.TESTFTP)));
        this.testFtpPath = this.createPath_2(storeFrontData.TESTFTPPATH, storeHashMap);
        this.testFtpUserName = ((JString)(storeHashMap.get_(storeFrontData.TESTFTPUSERNAME)));
        this.testFtpPassword = ((JString)(storeHashMap.get_(storeFrontData.TESTFTPPASSWORD)));
        jtemp14 = EntryData_getInstance();
        this.timeCreated = ((JString)(storeHashMap.get_(jtemp14.TIMECREATED)));
        jtemp15 = EntryData_getInstance();
        this.lastModified = ((JString)(storeHashMap.get_(jtemp15.LASTMODIFIED)));
   }
   virtual Boolean isNameValid()
   {
      StringValidationUtil jtemp16;
      CommonSeps jtemp17;
      Replace jtemp18;
        jtemp16 = StringValidationUtil_getInstance();
        if (!jtemp16.isValidRequired(this.name, this.MINSTORENAMELENGTH, this.MAXCHAR)) {
            return false;
        } else {
            bool isEscapedCharactersContained;
            JString storeNameEscaped;
            StringValidationUtil stringValidationUtil;
            bool isSpacesContained;
            isEscapedCharactersContained = false;
            storeNameEscaped = StringEscapeUtils_escapeHtml3(this.name);
            if (this.name.compareTo(storeNameEscaped) != 0) {
                isEscapedCharactersContained = true;
            }
            stringValidationUtil = StringValidationUtil_getInstance();
            isSpacesContained = false;
            if (stringValidationUtil.containsSpaces(this.name)) {
                isSpacesContained = true;
            }
            if (isSpacesContained || isEscapedCharactersContained) {
                HashMap hashMap;
                hashMap = SpecialCharacterUtil_getHashMap();
                jtemp17 = CommonSeps_getInstance();
                hashMap.put((void *)(((JString *) JR_arrayOfRef(1, jtemp17.SPACE))), (void *)(this.ONE_EMPTY_STRING_ARRAY));
                jtemp18 = (Replace { }).jinit_Replace_1(hashMap);
                this.name = jtemp18.all(this.name);
            }
        }
        return true;
   }
   virtual Boolean isValid()
   {
        Boolean valid;
        StringValidationUtil stringValidationUtil;
        valid = true;
        valid = this.isNameValid();
        stringValidationUtil = StringValidationUtil_getInstance();
        if (!stringValidationUtil.isValidRequired(this.basketName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.homeHostName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.homeHostNamePath.toString(), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.hostName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.hostNamePath.toString(), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.testHomeHostName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.testHomeHostNamePath.toString(), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.testHostName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.testHostNamePath.toString(), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.imagePath.toString(), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.staticPath.toString(), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.categoryPath.toString(), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.inventoryControl, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.subStores, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.tagLocation, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidRequired(this.packageLocation, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.ftp, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.ftpPath.toString(), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.ftpUserName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.ftpPassword, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.testFtp, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.testFtpPath.toString(), this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.testFtpUserName, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (!stringValidationUtil.isValidNotRequired(this.testFtpPassword, this.MINCHAR, this.MAXCHAR)) {
            valid = false;
        }
        if (valid.booleanValue() == true) {
            return true;
        } else {
            return false;
        }
   }
   virtual JString nameValidationInfo()
   {
        StringValidationUtil stringValidationUtil;
        stringValidationUtil = StringValidationUtil_getInstance();
        if (!stringValidationUtil.isValidRequired(this.name, this.MINCHAR, this.MAXCHAR)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Name is invalid. Must be < "));
            stringBuffer.appendint(this.MAXCHAR);
            stringBuffer.append(JR_lit(" and > 0 characters.<br>"));
            return stringBuffer.toString();
        }
        return this.EMPTY_STRING;
   }
   virtual JString validationInfo()
   {
      LogConfigTypeFactory jtemp19;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            StringValidationUtil stringValidationUtil;
            StringMaker stringBuffer;
            stringValidationUtil = StringValidationUtil_getInstance();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.nameValidationInfo());
            if (!stringValidationUtil.isValidRequired(this.basketName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_lit("Basket name is invalid. Must be < "));
                stringBuffer.appendint(this.MAXCHAR);
                stringBuffer.append(JR_lit(" and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidRequired(this.homeHostName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_lit("Home host name is invalid. Must be < "));
                stringBuffer.appendint(this.MAXCHAR);
                stringBuffer.append(JR_lit(" and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired(this.homeHostNamePath.toString(), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_lit("Home host name path is invalid. Must be < "));
                stringBuffer.appendint(this.MAXCHAR);
                stringBuffer.append(JR_lit(" and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidRequired(this.hostName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_lit("Host name is invalid. Must be < "));
                stringBuffer.appendint(this.MAXCHAR);
                stringBuffer.append(JR_lit(" and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidRequired(this.hostNamePath.toString(), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_lit("Host name path is invalid. Must be < "));
                stringBuffer.appendint(this.MAXCHAR);
                stringBuffer.append(JR_lit(" and > 0 characters.<br>"));
            }
            if (!stringValidationUtil.isValidNotRequired(this.testHomeHostName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Test home host name is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.testHomeHostNamePath.toString(), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Test home host name path is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.testHostName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Test host name is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.testHostNamePath.toString(), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Test host name path is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidRequired(this.imagePath.toString(), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Image path is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidRequired(this.staticPath.toString(), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Static path is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidRequired(this.categoryPath.toString(), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Category path is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidRequired(this.inventoryControl, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Inventory control is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.subStores, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Sub stores is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.tagLocation, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Tag location is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidRequired(this.packageLocation, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Package location is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.ftp, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Ftp is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.ftpPath.toString(), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Ftp path is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.ftpUserName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Ftp username is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.ftpPassword, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Ftp password is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.testFtp, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Test ftp is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.testFtpPath.toString(), this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Test ftp Path is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.testFtpUserName, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Test ftp username is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            if (!stringValidationUtil.isValidNotRequired(this.testFtpPassword, this.MINCHAR, this.MAXCHAR)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Test ftp password is invalid. Must be < ")), JR_ofInt(this.MAXCHAR))), JR_ofString(JR_lit(" and > 0 characters.<br>"))));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Validating Form");
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString getTestHtmlPath()
   {
        return URLGLOBALS_getTestHtmlPath() + this.getCurrentHostNamePath();
   }
   virtual JString getCurrentHostName()
   {
        JString location;
        location = this.EMPTY_STRING;
        if (URLGLOBALS_isTestingMode()) {
            location = this.getTestHostName();
        } else {
            location = this.getHostName();
        }
        return location;
   }
   virtual JString getCurrentHostNamePath()
   {
        JString location;
        location = this.EMPTY_STRING;
        if (URLGLOBALS_isTestingMode()) {
            location = this.getTestHostNamePath();
        } else {
            location = this.getHostNamePath();
        }
        return location;
   }
   virtual JString getCurrentHomeHostName()
   {
        JString location;
        location = this.EMPTY_STRING;
        if (URLGLOBALS_isTestingMode()) {
            location = this.getTestHomeHostName();
        } else {
            location = this.getHomeHostName();
        }
        return location;
   }
   virtual JString getCurrentHomeHostNamePath()
   {
        JString location;
        location = this.EMPTY_STRING;
        if (URLGLOBALS_isTestingMode()) {
            location = this.getTestHomeHostNamePath();
        } else {
            location = this.getHomeHostNamePath();
        }
        return location;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getBasketName()
   {
        return this.basketName;
   }
   virtual JString getHomeHostName()
   {
        return this.homeHostName;
   }
   virtual JString getHomeHostNamePath()
   {
        return this.homeHostNamePath.toString();
   }
   virtual JString getHostName()
   {
        return this.hostName;
   }
   virtual JString getHostNamePath()
   {
        return this.hostNamePath.toString();
   }
   virtual JString getTestHomeHostName()
   {
        return this.testHomeHostName;
   }
   virtual JString getTestHomeHostNamePath()
   {
        return this.testHomeHostNamePath.toString();
   }
   virtual JString getTestHostName()
   {
        return this.testHostName;
   }
   virtual JString getTestHostNamePath()
   {
        return this.testHostNamePath.toString();
   }
   virtual JString getStaticPath()
   {
        return this.staticPath.toString();
   }
   virtual JString getCategoryPath()
   {
        return this.categoryPath.toString();
   }
   virtual JString getInventoryControl()
   {
        return this.inventoryControl;
   }
   virtual BasicArrayList getSubStores()
   {
      CommonSeps jtemp20;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Tokenizer tokenizer;
            BasicArrayList subStoreVector;
            jtemp20 = CommonSeps_getInstance();
            tokenizer = (Tokenizer { }).jinit_Tokenizer_1(jtemp20.SEMICOLON);
            subStoreVector = tokenizer.getTokensFromString(this.subStores, (BasicArrayListD { }).jinit_BasicArrayListD_0());
            { BasicArrayList jreturnValue = subStoreVector; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString getTagLocation()
   {
        return this.tagLocation;
   }
   virtual JString getPackageLocation()
   {
        return this.packageLocation;
   }
   virtual JString getFtp()
   {
        return this.ftp;
   }
   virtual JString getFtpUserName()
   {
        return this.ftpUserName;
   }
   virtual JString getFtpPassword()
   {
        return this.ftpPassword;
   }
   virtual JString getTestFtp()
   {
        return this.testFtp;
   }
   virtual JString getTestFtpUserName()
   {
        return this.testFtpUserName;
   }
   virtual JString getTestFtpPassword()
   {
        return this.testFtpPassword;
   }
   virtual JString getFtpPath()
   {
        return this.ftpPath.toString();
   }
   virtual JString getTestFtpPath()
   {
        return this.testFtpPath.toString();
   }
   virtual JString getTimeCreated()
   {
        return this.timeCreated;
   }
   virtual JString getLastModified()
   {
        return this.lastModified;
   }
   virtual void setName(JString value)
   {
        this.name = value;
   }
   virtual void setBasketName(JString value)
   {
        this.basketName = value;
   }
   virtual void setHomeHostName(JString value)
   {
        this.homeHostName = value;
   }
   virtual void setHomeHostNamePath(JString value)
   {
      StringUtil jtemp21;
        jtemp21 = StringUtil_getInstance();
        this.homeHostNamePath = (AbPath { }).jinit_AbPath_2(value, jtemp21.EMPTY_STRING);
   }
   virtual void setHostName(JString value)
   {
        this.hostName = value;
   }
   virtual void setHostNamePath(JString value)
   {
      StringUtil jtemp22;
        jtemp22 = StringUtil_getInstance();
        this.hostNamePath = (AbPath { }).jinit_AbPath_2(value, jtemp22.EMPTY_STRING);
   }
   virtual void setTestHomeHostName(JString value)
   {
        this.testHomeHostName = value;
   }
   virtual void setTestHomeHostNamePath(JString value)
   {
      StringUtil jtemp23;
        jtemp23 = StringUtil_getInstance();
        this.testHomeHostNamePath = (AbPath { }).jinit_AbPath_2(value, jtemp23.EMPTY_STRING);
   }
   virtual void setTestHostName(JString value)
   {
        this.testHostName = value;
   }
   virtual void setTestHostNamePath(JString value)
   {
      StringUtil jtemp24;
        jtemp24 = StringUtil_getInstance();
        this.testHostNamePath = (AbPath { }).jinit_AbPath_2(value, jtemp24.EMPTY_STRING);
   }
   virtual void setImagePath(JString value)
   {
      StringUtil jtemp25;
        jtemp25 = StringUtil_getInstance();
        this.imagePath = (AbPath { }).jinit_AbPath_2(value, jtemp25.EMPTY_STRING);
   }
   virtual void setStaticPath(JString value)
   {
      StringUtil jtemp26;
        jtemp26 = StringUtil_getInstance();
        this.staticPath = (AbPath { }).jinit_AbPath_2(value, jtemp26.EMPTY_STRING);
   }
   virtual void setCategoryPath(JString value)
   {
      StringUtil jtemp27;
        jtemp27 = StringUtil_getInstance();
        this.categoryPath = (AbPath { }).jinit_AbPath_2(value, jtemp27.EMPTY_STRING);
   }
   virtual void setSubStores(JString value)
   {
        this.subStores = value;
   }
   virtual void setTagLocation(JString value)
   {
        this.tagLocation = value;
   }
   virtual void setPackageLocation(JString value)
   {
        this.packageLocation = value;
   }
   virtual void setInventoryControl(JString value)
   {
        this.inventoryControl = value;
   }
   virtual void getPackageLocation_1(JString value)
   {
        this.packageLocation = value;
   }
   virtual void setFtp(JString value)
   {
        this.ftp = value;
   }
   virtual void setFtpUserName(JString value)
   {
        this.ftpUserName = value;
   }
   virtual void setFtpPassword(JString value)
   {
        this.ftpPassword = value;
   }
   virtual void setTestFtp(JString value)
   {
        this.testFtp = value;
   }
   virtual void setTestFtpUserName(JString value)
   {
        this.testFtpUserName = value;
   }
   virtual void setTestFtpPassword(JString value)
   {
        this.testFtpPassword = value;
   }
   virtual void setTimeCreated(JString value)
   {
        this.timeCreated = value;
   }
   virtual void setLastModified(JString value)
   {
        this.lastModified = value;
   }
   virtual void setFtpPath(JString value)
   {
      StringUtil jtemp28;
        jtemp28 = StringUtil_getInstance();
        this.ftpPath = (AbPath { }).jinit_AbPath_2(value, jtemp28.EMPTY_STRING);
   }
   virtual void setTestFtpPath(JString value)
   {
      StringUtil jtemp29;
        jtemp29 = StringUtil_getInstance();
        this.testFtpPath = (AbPath { }).jinit_AbPath_2(value, jtemp29.EMPTY_STRING);
   }
   bool createDirectories()
   {
      StringUtil jtemp30;
      StringUtil jtemp31;
      StringUtil jtemp32;
        AbPath storeAbPath;
        jtemp30 = StringUtil_getInstance();
        storeAbPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofObject(this.getCurrentHomeHostNamePath())), jtemp30.EMPTY_STRING);
        if (!this.directory.create_1_AbPath(storeAbPath)) {
            return false;
        }
        jtemp31 = StringUtil_getInstance();
        if (!this.directory.create_1_AbPath((AbPath { }).jinit_AbPath_2(storeAbPath + this.getCategoryPath(), jtemp31.EMPTY_STRING))) {
            return false;
        }
        jtemp32 = StringUtil_getInstance();
        if (!this.directory.create_1_AbPath((AbPath { }).jinit_AbPath_2(storeAbPath + this.getStaticPath(), jtemp32.EMPTY_STRING))) {
            return false;
        }
        return true;
   }
   virtual void install(int current, int total)
   {
      FREEBLISKET_PATH_GLOBALS jtemp33;
      FREEBLISKET_PATH_GLOBALS jtemp34;
      StringUtil jtemp35;
      AbPathData jtemp36;
      StringUtil jtemp37;
      AbPathData jtemp38;
      StringUtil jtemp39;
      LogConfigTypeFactory jtemp40;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            StringMaker stringBuffer;
            JString viewPath;
            AbPath fromDirectoryAbPath;
            AbPath fromSpecialDirectoryAbPath;
            AbPath toDirectoryAbPath;
            int viewTotal;
            int installTotal;
            if (!this.createDirectories()) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Unable to create store directories")));
            }
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(URLGLOBALS_getMainPath());
            jtemp33 = FREEBLISKET_PATH_GLOBALS_getInstance();
            stringBuffer.append(jtemp33.XSLPATH);
            viewPath = stringBuffer.toString();
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(viewPath);
            jtemp34 = FREEBLISKET_PATH_GLOBALS_getInstance();
            stringBuffer.append(jtemp34.INSTALLPATH);
            jtemp35 = StringUtil_getInstance();
            fromDirectoryAbPath = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp35.EMPTY_STRING);
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(viewPath);
            stringBuffer.append(JR_lit("special"));
            jtemp36 = AbPathData_getInstance();
            stringBuffer.append(jtemp36.SEPARATOR);
            jtemp37 = StringUtil_getInstance();
            fromSpecialDirectoryAbPath = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp37.EMPTY_STRING);
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(viewPath);
            stringBuffer.append(this.getName());
            jtemp38 = AbPathData_getInstance();
            stringBuffer.append(jtemp38.SEPARATOR);
            jtemp39 = StringUtil_getInstance();
            toDirectoryAbPath = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp39.EMPTY_STRING);
            if (current == 0) {
                if (!this.directory.create_1_AbPath(toDirectoryAbPath)) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Unable to create store view directory: ")), JR_ofString(toDirectoryAbPath.toString()))));
                }
            }
            viewTotal = (total * 85) / 100;
            installTotal = (total * 93) / 100;
            if (current < viewTotal) {
                AbFile file;
                file = AbFile_createAbFileFromAbPath(fromSpecialDirectoryAbPath);
                if (file.isDirectory()) {
                    int halfViewTotal;
                    halfViewTotal = viewTotal / 2;
                    if (current < halfViewTotal) {
                        this.installViews(fromSpecialDirectoryAbPath, toDirectoryAbPath, current, halfViewTotal);
                    } else if (current < viewTotal) {
                        this.installViews(fromDirectoryAbPath, toDirectoryAbPath, current - halfViewTotal, viewTotal - halfViewTotal);
                    }
                } else {
                    this.installViews(fromDirectoryAbPath, toDirectoryAbPath, current, viewTotal);
                }
            } else if (current < installTotal) {
                this.installResources(fromDirectoryAbPath, current - viewTotal, installTotal - viewTotal);
            } else {
                this.installMedia(fromDirectoryAbPath, current - installTotal, total - installTotal);
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp40 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp40.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("install()"), e);
            }
            JR_throw(e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void installViews(AbPath fromDirectoryAbPath, AbPath toDirectoryAbPath, int current, int total)
   {
      FileUtil jtemp41;
        jtemp41 = FileUtil_getInstance();
        jtemp41.copyDirectoryPortion(fromDirectoryAbPath, toDirectoryAbPath, true, false, current, total);
   }
   void installResources(AbPath fromDirectoryAbPath, int current, int total)
   {
      AbPathData jtemp42;
      AbPathData jtemp43;
      StringUtil jtemp44;
      AbPathData jtemp45;
      StringUtil jtemp46;
      FileUtil jtemp47;
        StringMaker stringBuffer;
        AbPath installCategoryAbPath;
        AbPath categoryAbPath;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(fromDirectoryAbPath.toString());
        jtemp42 = AbPathData_getInstance();
        stringBuffer.append(jtemp42.SEPARATOR);
        stringBuffer.append(JR_lit("Resources"));
        jtemp43 = AbPathData_getInstance();
        stringBuffer.append(jtemp43.SEPARATOR);
        jtemp44 = StringUtil_getInstance();
        installCategoryAbPath = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp44.EMPTY_STRING);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(URLGLOBALS_getMainPath());
        stringBuffer.append(this.getCurrentHomeHostNamePath());
        jtemp45 = AbPathData_getInstance();
        stringBuffer.append(jtemp45.SEPARATOR);
        stringBuffer.append(this.getCategoryPath());
        jtemp46 = StringUtil_getInstance();
        categoryAbPath = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp46.EMPTY_STRING);
        jtemp47 = FileUtil_getInstance();
        jtemp47.copyDirectoryPortion(installCategoryAbPath, categoryAbPath, true, false, current, total);
   }
   void installMedia(AbPath fromDirectoryAbPath, int current, int total)
   {
      AbPathData jtemp48;
      FREEBLISKET_PATH_GLOBALS jtemp49;
      AbPathData jtemp50;
      StringUtil jtemp51;
      StringUtil jtemp52;
      FileUtil jtemp53;
        StringMaker stringBuffer;
        AbPath viewStoreImagesDirectoryAbPath;
        AbPath storeAbPath;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(fromDirectoryAbPath.toString());
        jtemp48 = AbPathData_getInstance();
        stringBuffer.append(jtemp48.SEPARATOR);
        jtemp49 = FREEBLISKET_PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp49.TEMPLATEPATH);
        stringBuffer.append(JR_lit("images"));
        jtemp50 = AbPathData_getInstance();
        stringBuffer.append(jtemp50.SEPARATOR);
        jtemp51 = StringUtil_getInstance();
        viewStoreImagesDirectoryAbPath = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp51.EMPTY_STRING);
        jtemp52 = StringUtil_getInstance();
        storeAbPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofObject(this.getCurrentHomeHostNamePath())), jtemp52.EMPTY_STRING);
        jtemp53 = FileUtil_getInstance();
        jtemp53.copyDirectoryPortion(viewStoreImagesDirectoryAbPath, storeAbPath, true, false, current, total);
   }
   virtual BasicArrayList toVector()
   {
      Long jtemp54;
        BasicArrayList dataVector;
        ContextConfigurationDomDocumentMapping contextConfigurationDomDocumentMapping;
        Calendar calendar;
        JString time;
        dataVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        dataVector.add(this.name);
        dataVector.add(this.homeHostName);
        dataVector.add(this.homeHostNamePath.toString());
        dataVector.add(this.hostName);
        dataVector.add(this.hostNamePath.toString());
        dataVector.add(this.testHomeHostName);
        dataVector.add(this.testHomeHostNamePath.toString());
        dataVector.add(this.testHostName);
        dataVector.add(this.testHostNamePath.toString());
        dataVector.add(this.imagePath.toString());
        dataVector.add(this.staticPath.toString());
        dataVector.add(this.categoryPath.toString());
        dataVector.add(this.inventoryControl);
        contextConfigurationDomDocumentMapping = (ContextConfigurationDomDocumentMapping { }).jinit_ContextConfigurationDomDocumentMapping_1(this.getContextConfigurationInterface());
        dataVector.add(contextConfigurationDomDocumentMapping.toDomDocumentString());
        dataVector.add(this.subStores);
        dataVector.add(this.tagLocation);
        dataVector.add(this.packageLocation);
        dataVector.add(this.ftp);
        dataVector.add(this.ftpPath.toString());
        dataVector.add(this.ftpUserName);
        dataVector.add(this.ftpPassword);
        dataVector.add(this.testFtp);
        dataVector.add(this.testFtpPath.toString());
        dataVector.add(this.testFtpUserName);
        dataVector.add(this.testFtpPassword);
        calendar = Calendar_getInstance();
        jtemp54 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp54.toString());
        dataVector.add(time);
        dataVector.add(time);
        return dataVector;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp55;
      Long jtemp56;
      EntryData jtemp57;
        StoreFrontData storeFrontData;
        HashMap dataHashMap;
        ContextConfigurationDomDocumentMapping contextConfigurationDomDocumentMapping;
        Calendar calendar;
        JString time;
        storeFrontData = StoreFrontData_getInstance();
        jtemp55 = StdUtil_getInstance();
        dataHashMap = jtemp55.createHashMap();
        dataHashMap.put(storeFrontData.NAME, this.name);
        dataHashMap.put(storeFrontData.HOMEHOSTNAME, this.homeHostName);
        dataHashMap.put(storeFrontData.HOMEHOSTNAMEPATH, this.homeHostNamePath.toString());
        dataHashMap.put(storeFrontData.HOSTNAME, this.hostName);
        dataHashMap.put(storeFrontData.HOSTNAMEPATH, this.hostNamePath.toString());
        dataHashMap.put(storeFrontData.TESTHOMEHOSTNAME, this.testHomeHostName);
        dataHashMap.put(storeFrontData.TESTHOMEHOSTNAMEPATH, this.testHomeHostNamePath.toString());
        dataHashMap.put(storeFrontData.TESTHOSTNAME, this.testHostName);
        dataHashMap.put(storeFrontData.TESTHOSTNAMEPATH, this.testHostNamePath.toString());
        dataHashMap.put(storeFrontData.IMAGEPATH, this.imagePath.toString());
        dataHashMap.put(storeFrontData.STATICPATH, this.staticPath.toString());
        dataHashMap.put(storeFrontData.CATEGORYPATH, this.categoryPath.toString());
        dataHashMap.put(storeFrontData.INVENTORYCONTROL, this.inventoryControl);
        contextConfigurationDomDocumentMapping = (ContextConfigurationDomDocumentMapping { }).jinit_ContextConfigurationDomDocumentMapping_1(this.getContextConfigurationInterface());
        dataHashMap.put(storeFrontData.CONFIGURATION, contextConfigurationDomDocumentMapping.toDomDocumentString());
        dataHashMap.put(storeFrontData.SUBSTORES, this.subStores);
        dataHashMap.put(storeFrontData.TAGLOCATION, this.tagLocation);
        dataHashMap.put(storeFrontData.PACKAGELOCATION, this.packageLocation);
        dataHashMap.put(storeFrontData.FTP, this.ftp);
        dataHashMap.put(storeFrontData.FTPPATH, this.ftpPath.toString());
        dataHashMap.put(storeFrontData.FTPUSERNAME, this.ftpUserName);
        dataHashMap.put(storeFrontData.FTPPASSWORD, this.ftpPassword);
        dataHashMap.put(storeFrontData.TESTFTP, this.testFtp);
        dataHashMap.put(storeFrontData.TESTFTPPATH, this.testFtpPath.toString());
        dataHashMap.put(storeFrontData.TESTFTPUSERNAME, this.testFtpUserName);
        dataHashMap.put(storeFrontData.TESTFTPPASSWORD, this.testFtpPassword);
        calendar = Calendar_getInstance();
        jtemp56 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp56.toString());
        jtemp57 = EntryData_getInstance();
        dataHashMap.put(jtemp57.LASTMODIFIED, time);
        return dataHashMap;
   }
   virtual JObject getKey()
   {
        return ((JObject)(this.getName()));
   }
   virtual JObject getContextConfigurationInterface()
   {
        return this.contextConfigurationInterface;
   }
   virtual void setContextConfigurationInterface(JObject contextConfigurationInterface)
   {
        this.contextConfigurationInterface = contextConfigurationInterface;
   }
};

JString StoreFront_RESOURCES;

void StoreFront_jclinit()
{
   static bool jdone = false;
      AbPathData jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = AbPathData_getInstance();
    
   StoreFront_RESOURCES = JR_concat(JR_ofString(JR_lit(" Resources")), JR_ofString(jtemp1.SEPARATOR));
}


