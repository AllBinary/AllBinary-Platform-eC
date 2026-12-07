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
// package views.admin.inventory.listings
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ProductListingInterface"
import "LogUtil"
import "Directory"
import "BasicItemData"
import "StoreFrontsEntity"
import "StaticPagesEntity"
import "InventoryEntity"
import "SearchRequest"
import "InventoryColumnUtil"
import "BasicArrayList"
import "AbPathData"
import "UniqueTokens"
import "HashSet"
import "StoreFrontInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbFile"
import "DataOutputStreamFactory"
import "AbDataOutputStream"
import "StreamUtil"
import "StringMaker"
import "SpecialCharacterUtil"
import "HashMap"
import "CommonSeps"
import "StringUtil"
import "Replace"
import "SearchParams"
import "CommonPhoneStrings"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "InventorySearchUtil"
import "InputOutputTypeData"
import "AbPath"
import "Set"
import "BasicArrayListD"
import "URLGLOBALS"
import "StdUtil"
import "GLOBALS2"

public class ProductListing : JObject
{
public:
   LogUtil logUtil;
   Directory directory;
   BasicItemData basicItemData;
   StoreFrontsEntity storeFronts;
   StaticPagesEntity staticPages;
   InventoryEntity inventory;
   SearchRequest searchRequest;
   JString INVENTORY;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProductListingInterface") || JObject::jimplements(jname);
   }

   void jfields_ProductListing()
   {
    this.logUtil = LogUtil_getInstance();
    this.directory = Directory_getInstance();
    this.basicItemData = BasicItemData_getInstance();
    this.INVENTORY = JR_lit(".InventoryView");
   }
   ProductListing jinit_ProductListing_1(SearchRequest searchRequest)
   {
      jinit_JObject_0();
      jfields_ProductListing();
      {
        this.searchRequest = searchRequest;
        this.storeFronts = (StoreFrontsEntity { }).jinit_StoreFrontsEntity_0();
        this.staticPages = (StaticPagesEntity { }).jinit_StaticPagesEntity_0();
        this.inventory = (InventoryEntity { }).jinit_InventoryEntity_0();
      }
      return this;
   }
   HashSet getHashSet(JObject storeFront)
   {
      AbPathData jtemp1;
        InventoryColumnUtil inventoryColumnUtil;
        BasicArrayList keywords;
        BasicArrayList subStoreVector;
        int size;
        UniqueTokens uniqueTokens;
        HashSet keywordHashSet;
        inventoryColumnUtil = InventoryColumnUtil_getInstance();
        keywords = inventoryColumnUtil.getColumnWhereLike(this.inventory, ((JString)((void * (*)(void *))JR_method(storeFront, "getCategoryPath"))(storeFront)), this.basicItemData.KEYWORDS);
        subStoreVector = ((BasicArrayList)((void * (*)(void *))JR_method(storeFront, "getSubStores"))(storeFront));
        size = subStoreVector.size();
        { int index; for (index = 0; index < size; index++) {
            JString subStore;
            BasicArrayList substoreKeywords;
            subStore = ((JString)(subStoreVector.get_(index)));
            jtemp1 = AbPathData_getInstance();
            substoreKeywords = inventoryColumnUtil.getColumnWhereLike(this.inventory, JR_concat(JR_ofString(jtemp1.SEPARATOR), JR_ofString(subStore)), this.basicItemData.CATEGORY);
            keywords.addAllList(substoreKeywords);
        } }
        uniqueTokens = (UniqueTokens { }).jinit_UniqueTokens_0();
        keywordHashSet = uniqueTokens.getWhithoutDashesAndSkipNumberOnlyTokens(keywords);
        return keywordHashSet;
   }
   void savePage(JString file, JString data)
   {
      LogConfigTypeFactory jtemp2;
      DataOutputStreamFactory jtemp3;
      StreamUtil jtemp4;
      LogConfigTypeFactory jtemp5;
        AbFile newFile;
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.STATICPAGEGENERATIONLOGGING)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Creating File: ")), JR_ofString(file)), this, JR_lit("generateAll()"));
        }
        newFile = AbFile_createAbFile(file);
        if (newFile.exists()) {
            newFile.delete_();
        }
        newFile.createNewFile();
        if (newFile.exists()) {
            AbDataOutputStream idOutData;
            jtemp3 = DataOutputStreamFactory_getInstance();
            idOutData = jtemp3.getInstanceForAbFile(newFile);
            idOutData.writeBytes(data);
            idOutData.flush();
            jtemp4 = StreamUtil_getInstance();
            jtemp4.close(idOutData);
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.STATICPAGEGENERATIONLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Wrote Total Bytes: ")), JR_ofInt(newFile.length())), this, JR_lit("generateAll()"));
            }
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Could Not Create: ")), JR_ofString(file))));
        }
   }
   void create(JString keywordData, HashMap keywordFilenameHashMap, BasicArrayList vector, AbPath staticPath)
   {
      CommonSeps jtemp6;
      StringUtil jtemp7;
      Replace jtemp8;
      CommonPhoneStrings jtemp9;
      LogConfigTypeFactory jtemp10;
      StringUtil jtemp11;
      Integer jtemp12;
      AbPathData jtemp13;
      InputOutputTypeData jtemp14;
        StringMaker stringBuffer;
        HashMap hashMap;
        JString pageName;
        SearchParams searchParams;
        JObject abeClientInformation;
        InventorySearchUtil inventorySearchUtil;
        JString * productListingPages;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        hashMap = SpecialCharacterUtil_getHashMap();
        jtemp6 = CommonSeps_getInstance();
        jtemp7 = StringUtil_getInstance();
        hashMap.put(jtemp6.SPACE, jtemp7.EMPTY_STRING);
        jtemp8 = (Replace { }).jinit_Replace_1(hashMap);
        pageName = jtemp8.all(keywordData);
        searchParams = this.searchRequest.getParams();
        searchParams.add(this.basicItemData.KEYWORDS, keywordData);
        jtemp9 = CommonPhoneStrings_getInstance();
        searchParams.setStartPage(jtemp9.ZERO);
        this.searchRequest.setParams(searchParams);
        this.searchRequest.setFileBaseName(pageName);
        abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
        inventorySearchUtil = InventorySearchUtil_getInstance();
        productListingPages = inventorySearchUtil.search(abeClientInformation, this.searchRequest, vector);
        { int index; for (index = 0; index < JR_len(productListingPages); index++) {
            JString indexStr;
            JString file;
            if (productListingPages[index] == null) {
                break;
            }
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.STATICPAGEGENERATIONLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Saving Listing: ")), JR_ofInt(index)), this, JR_lit("generateAll()"));
            }
            jtemp11 = StringUtil_getInstance();
            indexStr = jtemp11.EMPTY_STRING;
            if (index > 0) {
                jtemp12 = (Integer { }).jinit_Integer_1(index);
                indexStr = jtemp12.toString();
            }
            keywordFilenameHashMap.put(keywordData, JR_concat(JR_ofString(pageName), JR_ofString(indexStr)));
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(staticPath.toString());
            stringBuffer.append(pageName);
            stringBuffer.append(indexStr);
            jtemp13 = AbPathData_getInstance();
            stringBuffer.append(jtemp13.EXTENSION_SEP);
            jtemp14 = InputOutputTypeData_getInstance();
            stringBuffer.append(jtemp14.DEFAULT);
            file = stringBuffer.toString();
            if (!this.directory.create_1_AbPath(staticPath)) {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Could Not Create Directory: ")), JR_ofObject(staticPath))));
            }
            this.savePage(file, productListingPages[index]);
        } }
   }
   void addStaticPageInfoToDatabase(JObject storeFront, HashMap keywordFilenameHashMap)
   {
        JObject keywordHashSet;
        JObject * keywordArray;
        int size;
        keywordHashSet = keywordFilenameHashMap.keySet();
        keywordArray = ((JObject *)((void * (*)(void *))JR_method(keywordHashSet, "toArray"))(keywordHashSet));
        size = JR_len(keywordArray);
        { int index; for (index = 0; index < size; index++) {
            BasicArrayList insertVector;
            JString keywordData;
            JString fileName;
            insertVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            keywordData = ((JString)(keywordArray[index]));
            fileName = ((JString)(keywordFilenameHashMap.get_(keywordData)));
            insertVector.add(((JString)((void * (*)(void *))JR_method(storeFront, "getName"))(storeFront)));
            insertVector.add(keywordData);
            insertVector.add(fileName);
            this.staticPages.insert(insertVector);
        } }
   }
   virtual JString generateAll_0()
   {
      AbPathData jtemp15;
      StringUtil jtemp16;
      LogConfigTypeFactory jtemp17;
      StdUtil jtemp18;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject storeFront;
            StringMaker stringBuffer;
            AbPath staticPath;
            HashSet keywordHashSet;
            JObject * keywordArray;
            int size;
            HashMap keywordFilenameHashMap;
            InventorySearchUtil inventorySearchUtil;
            BasicArrayList vector;
            storeFront = this.searchRequest.getStoreFront();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(URLGLOBALS_getWebappPath());
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFront, "getName"))(storeFront)));
            jtemp15 = AbPathData_getInstance();
            stringBuffer.append(jtemp15.SEPARATOR);
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFront, "getStaticPath"))(storeFront)));
            jtemp16 = StringUtil_getInstance();
            staticPath = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp16.EMPTY_STRING);
            jtemp17 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.STATICPAGEGENERATIONLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Store Static Pages Path: ")), JR_ofObject(staticPath)), this, JR_lit("generateAll()"));
            }
            keywordHashSet = this.getHashSet(storeFront);
            keywordArray = keywordHashSet.toArray();
            size = JR_len(keywordArray);
            jtemp18 = StdUtil_getInstance();
            keywordFilenameHashMap = jtemp18.createHashMap();
            if (size == 0) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(JR_lit("Products For "));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFront, "getName"))(storeFront)));
                stringBuffer.append(JR_lit(" Store Not Found"));
                { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry1); return jreturnValue; }
            }
            inventorySearchUtil = InventorySearchUtil_getInstance();
            vector = inventorySearchUtil.getBasicItemIdColumn(this.searchRequest);
            { int index; for (index = 0; index < size; index++) {
                JString keywordData;
                keywordData = ((JString)(keywordArray[index]));
                if (keywordData.length() > 1) {
                    this.create(keywordData, keywordFilenameHashMap, vector, staticPath);
                }
            } }
            this.addStaticPageInfoToDatabase(storeFront, keywordFilenameHashMap);
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(JR_lit("Static Files Generated Successfully For "));
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFront, "getName"))(storeFront)));
            stringBuffer.append(JR_lit(" it used packages "));
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFront, "getPackageLocation"))(storeFront)));
            stringBuffer.append(this.INVENTORY);
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString generateAll_1(JString storeName)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            if (storeName != null) {
                if (storeName.compareTo((GLOBALS2_jclinit(), GLOBALS2_GENERATEALLSTORES)) != 0) {
                    this.searchRequest.setStoreFront(this.storeFronts.getStoreFrontInterface(storeName));
                    stringBuffer.append(this.generateAll_0());
                    stringBuffer.append(JR_lit("<br />"));
                } else {
                    BasicArrayList storeFrontVector;
                    int size;
                    storeFrontVector = this.storeFronts.getStoreFrontNames();
                    size = storeFrontVector.size();
                    { int index; for (index = 0; index < size; index++) {
                        storeName = ((JString)(storeFrontVector.get_(index)));
                        this.searchRequest.setStoreFront(this.storeFronts.getStoreFrontInterface(storeName));
                        stringBuffer.append(this.generateAll_0());
                        stringBuffer.append(JR_lit("<br />"));
                    } }
                }
            } else {
                { JString jreturnValue = JR_lit("Generation Failed No Store Specified<br/>"); JR_pop(&jtry2); return jreturnValue; }
            }
            stringBuffer.append(JR_lit("All Static Pages Generated<br/>"));
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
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
};


void ProductListing_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


