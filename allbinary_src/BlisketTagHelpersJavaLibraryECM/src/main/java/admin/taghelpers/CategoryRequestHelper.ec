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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ModifyTable"
import "LogUtil"
import "PageContext"
import "HashMap"
import "HttpServletRequest"
import "CategoryLoaderInterface"
import "CategoryInterface"
import "TransformInfoInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "CategoryData"
import "Map"
import "Set"
import "DomDocumentHelper"
import "Document"
import "DomSearchHelper"
import "Node"
import "XmlDocumentHelper"
import "StoreCategoryFactory"
import "StoreFrontData"
import "DomNodeHelper"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "TransformInfoBasic"
import "CategoryLoaderFactory"
import "CategoryComponent"
import "StringUtil"

public class CategoryRequestHelper : ModifyTable
{
public:
   LogUtil logUtil;
   PageContext pageContext;
   HashMap hashMap;
   HttpServletRequest request;
   JObject categoryLoaderInterface;
   JObject categoryInterface;
   JObject childCategoryInterface;
   JObject transformInfoInterface;

   void jfields_CategoryRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CategoryRequestHelper jinit_CategoryRequestHelper_2(HashMap hashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp1;
      jinit_ModifyTable_0();
      jfields_CategoryRequestHelper();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.request = ((HttpServletRequest)(pageContext.getRequest()));
            this.pageContext = pageContext;
            this.hashMap = hashMap;
            this.getXmlData();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("CategoryRequestHelper()"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual void getXmlData()
   {
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
      StoreCategoryFactory jtemp9;
      LogConfigTypeFactory jtemp10;
      LogConfigTypeFactory jtemp11;
      StoreCategoryFactory jtemp12;
      LogConfigTypeFactory jtemp13;
      LogConfigTypeFactory jtemp14;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject map;
            CategoryData categoryData;
            JObject keys;
            JObject * keyArray;
            int size;
            map = this.request.getParameterMap();
            categoryData = CategoryData_getInstance();
            keys = ((JObject)((void * (*)(void *))JR_method(map, "keySet"))(map));
            keyArray = ((JObject *)((void * (*)(void *))JR_method(keys, "toArray"))(keys));
            size = JR_len(keyArray);
            if (size > 0) {
                JString xmlRequest;
                int index;
                Document document;
                Node requestNode;
                Node parentCategoryNode;
                Node categoryNode;
                Node childCategoryNode;
                xmlRequest = ((JString)(keyArray[0]));
                index = 1;
                while (index < size && !xmlRequest.startsWith_1((CategoryRequestHelper_jclinit(), CategoryRequestHelper_categoryRequest))) {
                    xmlRequest = ((JString)(keyArray[index]));
                    if (xmlRequest.startsWith_1((CategoryRequestHelper_jclinit(), CategoryRequestHelper_categoryRequest))) {
                        break;
                    }
                }
                jtemp7 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.TAGHELPER)) {
                    this.logUtil.putF(xmlRequest, this, JR_lit("getXmlData()"));
                }
                document = DomDocumentHelper_create_1_String(xmlRequest);
                requestNode = DomSearchHelper_getNode(categoryData.REQUEST, document.getChildNodes());
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.TAGHELPER)) {
                    this.logUtil.putF(XmlDocumentHelper_toString1(document), this, JR_lit("getXmlData()"));
                }
                this.setCategoryLoader(requestNode);
                parentCategoryNode = DomSearchHelper_getNode(categoryData.PARENT, requestNode.getChildNodes());
                categoryNode = DomSearchHelper_getNode(categoryData.NAME, parentCategoryNode.getChildNodes());
                jtemp9 = (StoreCategoryFactory { }).jinit_StoreCategoryFactory_1(this.transformInfoInterface);
                this.categoryInterface = ((JObject)(jtemp9.getRootInstanceFromNode(categoryNode)));
                this.categoryInterface = ((JObject)((void * (*)(void *, void *))JR_method(this.categoryLoaderInterface, "get_"))(this.categoryLoaderInterface, this.categoryInterface));
                jtemp10 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.TAGHELPER)) {
                    ((void (*)(void *))JR_method(this.categoryInterface, "log"))(this.categoryInterface);
                    this.logUtil.putF(JR_lit("Loaded Parent Category"), this, JR_lit("getXmlData()"));
                }
                childCategoryNode = DomSearchHelper_getNodeNoThrow(categoryData.NAME, requestNode.getChildNodes());
                if (childCategoryNode != null) {
                    jtemp11 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.TAGHELPER)) {
                        this.logUtil.putF(JR_lit("Loading Child Category"), this, JR_lit("getXmlData()"));
                    }
                    jtemp12 = (StoreCategoryFactory { }).jinit_StoreCategoryFactory_1(this.transformInfoInterface);
                    this.childCategoryInterface = ((JObject)(jtemp12.getInstance1(childCategoryNode)));
                    jtemp13 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.TAGHELPER)) {
                        ((void (*)(void *))JR_method(this.childCategoryInterface, "log"))(this.childCategoryInterface);
                        this.logUtil.putF(JR_lit("Loaded Child Category"), this, JR_lit("getXmlData()"));
                    }
                } else {
                    this.childCategoryInterface = this.categoryInterface;
                }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getXmlData()"), e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void setCategoryLoader(Node requestNode)
   {
      StoreFrontData jtemp15;
        Node storeNameNode;
        jtemp15 = StoreFrontData_getInstance();
        storeNameNode = DomSearchHelper_getNode(jtemp15.NAME, requestNode.getChildNodes());
        if (storeNameNode != null) {
            JString storeName;
            storeName = DomNodeHelper_getTextNodeValue_1(storeNameNode);
            if (storeName != null) {
                JObject storeFrontInterface;
                StoreCategoryFactory storeCategoryFactory;
                storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
                this.transformInfoInterface = ((JObject)((TransformInfoBasic { }).jinit_TransformInfoBasic_3(storeFrontInterface, this.hashMap, this.pageContext)));
                if (this.transformInfoInterface == null) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("TransformInfo null")));
                }
                storeCategoryFactory = (StoreCategoryFactory { }).jinit_StoreCategoryFactory_1(this.transformInfoInterface);
                this.categoryLoaderInterface = CategoryLoaderFactory_getInstance1(storeCategoryFactory);
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Store Name Error: ")), JR_ofString(storeName))));
            }
        }
   }
   virtual JString insert()
   {
      LogConfigTypeFactory jtemp16;
      LogConfigTypeFactory jtemp17;
      LogConfigTypeFactory jtemp18;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString success;
            success = JR_lit("Successfully Added the following to the Category table");
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.SQLTAGS)) {
                this.logUtil.putF(JR_lit("inserting"), this, JR_lit("insert()"));
            }
            ((void (*)(void *, void *, void *))JR_method(this.categoryLoaderInterface, "insert"))(this.categoryLoaderInterface, this.categoryInterface, this.childCategoryInterface);
            jtemp17 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("insert()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to add item to Category");
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("insert()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString delete_()
   {
      CategoryData jtemp19;
      LogConfigTypeFactory jtemp20;
      LogConfigTypeFactory jtemp21;
      LogConfigTypeFactory jtemp22;
      LogConfigTypeFactory jtemp23;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JString success;
            jtemp19 = CategoryData_getInstance();
            success = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Successfully Removed ")), JR_ofString(jtemp19.NAME))), JR_ofString(JR_lit("=")))), JR_ofObject(((AbPath)((void * (*)(void *))JR_method(this.childCategoryInterface, "getPath"))(this.childCategoryInterface))));
            jtemp20 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.SQLTAGS)) {
                this.logUtil.putF(JR_lit("Deleting"), this, JR_lit("delete()"));
            }
            ((void (*)(void *, void *, void *))JR_method(this.categoryLoaderInterface, "delete_"))(this.categoryLoaderInterface, this.categoryInterface, this.childCategoryInterface);
            jtemp21 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("delete()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            {
                JR_Frame jtry5;
                Throwable jrethrow5 = null;
                JR_push(&jtry5);
                if (setjmp(jtry5.buf) == 0) {
                JString error;
                error = JR_concat(JR_ofString(JR_lit("Failed to remove category: ")), JR_ofObject(((AbPath)((void * (*)(void *))JR_method(this.childCategoryInterface, "getPath"))(this.childCategoryInterface))));
                jtemp22 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp22.SQLTAGSERROR)) {
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("delete()"), e);
                }
                { JString jreturnValue = error; JR_pop(&jtry5); return jreturnValue; }
                JR_pop(&jtry5);
                } else {
                Throwable jcaught5 = jtry5.exception;
                if (JR_isA(jcaught5, class(Exception))) {
                Exception e2 = (Exception)jcaught5;
                JString error;
                error = JR_lit("Failed to remove category and show the path of the failed category");
                jtemp23 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.SQLTAGSERROR)) {
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("delete()"), e2);
                }
                return error;
                }
                else jrethrow5 = jcaught5;
                }
                if (jrethrow5 != null) JR_throw(jrethrow5);
            }
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JString viewCategory()
   {
      CategoryComponent jtemp24;
      LogConfigTypeFactory jtemp25;
      LogConfigTypeFactory jtemp26;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            Document document;
            JString xmlString;
            jtemp24 = (CategoryComponent { }).jinit_CategoryComponent_1(this.childCategoryInterface);
            document = jtemp24.toXmlDoc();
            xmlString = XmlDocumentHelper_toString1(document);
            jtemp25 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp25.SQLTAGS)) {
                this.logUtil.putF(xmlString, this, JR_lit("viewCategory()"));
            }
            { JString jreturnValue = xmlString; JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            JString error;
            error = JR_lit("Failed to get Category");
            jtemp26 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp26.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("viewCategory()"), e);
            }
            return error;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual JString viewCategories()
   {
      StringUtil jtemp27;
      LogConfigTypeFactory jtemp28;
      LogConfigTypeFactory jtemp29;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            JString success;
            jtemp27 = StringUtil_getInstance();
            success = jtemp27.EMPTY_STRING;
            jtemp28 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp28.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("viewCategories()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            JString error;
            error = JR_lit("Failed to view Categories table");
            jtemp29 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp29.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("viewCategories()"), e);
            }
            return error;
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual JString update()
   {
      LogConfigTypeFactory jtemp30;
      LogConfigTypeFactory jtemp31;
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            JString success;
            success = JR_lit("New Item Successfully added");
            jtemp30 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp30.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("update()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry8); return jreturnValue; }
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            JString error;
            error = JR_lit("Failed to add Item");
            jtemp31 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp31.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update()"), e);
            }
            return error;
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
};

JString CategoryRequestHelper_categoryRequest;

void CategoryRequestHelper_jclinit()
{
   static bool jdone = false;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      CategoryData jtemp6;
   if (jdone) return;
   jdone = true;
   jtemp6 = CategoryData_getInstance();
    jtemp5 = (StringMaker { }).jinit_StringMaker_0();
    jtemp4 = jtemp5.append(JR_lit("<"));
    jtemp3 = jtemp4.append(jtemp6.REQUEST);
    jtemp2 = jtemp3.append(JR_lit(">"));
    
   CategoryRequestHelper_categoryRequest = jtemp2.toString();
}


