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
// package org.allbinary.data.tree.category
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CategoryModifierTree"
import "CategoryLoaderInterface"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CategoryFactoryInterface"
import "AbFile"
import "AbPath"
import "CryptFileReader"
import "CategoryData"
import "DomDocumentHelper"
import "Document"
import "CategoryInterface"
import "DomSearchHelper"
import "Node"
import "NodeList"
import "CategoryProperties"
import "CategoryPropertiesInterface"

public class CategoryLoader : CategoryModifierTree
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CategoryLoaderInterface") || !strcmp(jname, "CategoryModifierTreeInterface") || CategoryModifierTree::jimplements(jname);
   }

   void jfields_CategoryLoader()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CategoryLoader jinit_CategoryLoader_1(JObject categoryFactoryInterface)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_CategoryModifierTree_1(categoryFactoryInterface);
        jfields_CategoryLoader();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.CATEGORY)) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)"));
        }
      }
      return this;
   }
   virtual Document getDoc(JObject categoryInterface)
   {
      CategoryData jtemp4;
      CategoryData jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            
            if (((AbPath)((void * (*)(void *, void *))JR_method(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface)), "getPath"))(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface)), ((JObject)((void * (*)(void *))JR_method(categoryInterface, "getHierarchy"))(categoryInterface)))) != null) {
                AbPath fileAbPath;
                CryptFileReader cryptFileReader;
                Document document;
                
                if (((int (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getHierarchy"))(categoryInterface)), "getLevel"))(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getHierarchy"))(categoryInterface))) == 1) {
                    AbFile rootAbFile;
                    rootAbFile = AbFile_createAbFileFromAbPath(((AbPath)((void * (*)(void *))JR_method(categoryInterface, "getRootFilePath"))(categoryInterface)));
                    if (!rootAbFile.isDirectory()) {
                        rootAbFile.mkdirs();
                        if (!rootAbFile.isDirectory()) {
                            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Could Not Create Directory")));
                        }
                        this.save(categoryInterface);
                    }
                }
                fileAbPath = ((AbPath)((void * (*)(void *))JR_method(categoryInterface, "getFilePath"))(categoryInterface));
                jtemp4 = CategoryData_getInstance();
                jtemp5 = CategoryData_getInstance();
                cryptFileReader = (CryptFileReader { }).jinit_CryptFileReader_2(jtemp4.UNCRYPTED_EXTENSION, jtemp5.ENCRYPTED_EXTENSION);
                document = DomDocumentHelper_create_1_String(cryptFileReader.get_(fileAbPath));
                { Document jreturnValue = document; JR_pop(&jtry1); return jreturnValue; }
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Null Category")));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLLOGGING)) {
                {
                    JR_Frame jtry2;
                    Throwable jrethrow2 = null;
                    JR_push(&jtry2);
                    if (setjmp(jtry2.buf) == 0) {
                    ((void (*)(void *))JR_method(categoryInterface, "log"))(categoryInterface);
                    JR_pop(&jtry2);
                    } else {
                    Throwable jcaught2 = jtry2.exception;
                    if (JR_isA(jcaught2, class(Exception))) {
                    Exception e2 = (Exception)jcaught2;
                    this.logUtil.put(JR_lit("Could Not Log Category"), this, JR_lit("getDoc"), e);
                    }
                    else jrethrow2 = jcaught2;
                    }
                    if (jrethrow2 != null) JR_throw(jrethrow2);
                }
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("getDoc"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JObject get_(JObject categoryInterface)
   {
      CategoryData jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            Document document;
            Node categoryNode;
            document = this.getDoc(categoryInterface);
            jtemp7 = CategoryData_getInstance();
            categoryNode = DomSearchHelper_getNode(jtemp7.NAME, document.getChildNodes());
            { JObject jreturnValue = this.addProperties(categoryInterface, categoryNode.getChildNodes()); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JObject get__1_Document(Document document)
   {
      CategoryData jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            Node categoryNode;
            JObject loadedCategoryInterface;
            jtemp9 = CategoryData_getInstance();
            categoryNode = DomSearchHelper_getNode(jtemp9.NAME, document.getChildNodes());
            loadedCategoryInterface = ((JObject)((void * (*)(void *, void *))JR_method(this.categoryFactoryInterface, "getRootInstanceFromNode"))(this.categoryFactoryInterface, categoryNode));
            { JObject jreturnValue = this.addProperties(loadedCategoryInterface, categoryNode.getChildNodes()); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JObject getAll(JObject categoryInterface)
   {
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            Document document;
            document = this.getDoc(categoryInterface);
            { JObject jreturnValue = this.getAll_1_Document(document); JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   JObject getAll_1_Document(Document document)
   {
      CategoryData jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            Node categoryNode;
            JObject loadedCategoryInterface;
            jtemp12 = CategoryData_getInstance();
            categoryNode = DomSearchHelper_getNode(jtemp12.NAME, document.getChildNodes());
            loadedCategoryInterface = ((JObject)((void * (*)(void *, void *))JR_method(this.categoryFactoryInterface, "getRootInstanceFromNode"))(this.categoryFactoryInterface, categoryNode));
            { JObject jreturnValue = this.addProperties(loadedCategoryInterface, categoryNode.getChildNodes()); JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   JObject getAll_2(JObject parentCategoryInterface, NodeList categoryNodeList)
   {
      CategoryData jtemp15;
      LogConfigTypeFactory jtemp17;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            if (categoryNodeList != null) {
                { int index; for (index = 0; index < categoryNodeList.getLength(); index++) {
                    Node categoryNode;
                    categoryNode = categoryNodeList.item(index);
                    jtemp15 = CategoryData_getInstance();
                    
                    if (categoryNode != null && categoryNode.getNodeName().compareTo(jtemp15.NAME) == 0) {
                        JObject categoryInterface;
                        
                        categoryInterface = ((JObject)(((JObject)((void * (*)(void *, void *, void *, void *))JR_method(this.categoryFactoryInterface, "getInstance3"))(this.categoryFactoryInterface, ((JObject)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(parentCategoryInterface, "getHierarchy"))(parentCategoryInterface)), "getRoot"))(((JObject)((void * (*)(void *))JR_method(parentCategoryInterface, "getHierarchy"))(parentCategoryInterface)))), parentCategoryInterface, categoryNode))));
                        ((bool (*)(void *, void *))JR_method(parentCategoryInterface, "addChild"))(parentCategoryInterface, categoryInterface);
                    }
                } }
            }
            { JObject jreturnValue = parentCategoryInterface; JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            jtemp17 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   JObject addProperties(JObject loadedCategoryInterface, NodeList categoryNodeList)
   {
      CategoryData jtemp19;
      LogConfigTypeFactory jtemp20;
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            if (categoryNodeList != null) {
                { int index; for (index = 0; index < categoryNodeList.getLength(); index++) {
                    Node categoryNode;
                    categoryNode = categoryNodeList.item(index);
                    jtemp19 = CategoryData_getInstance();
                    
                    if (categoryNode != null && categoryNode.getNodeName().compareTo(jtemp19.NAME) == 0) {
                        JObject categoryPropertiesInterface;
                        categoryPropertiesInterface = ((JObject)((CategoryProperties { }).jinit_CategoryProperties_1_Node(categoryNode)));
                        ((bool (*)(void *, void *))JR_method(loadedCategoryInterface, "addChildProperty"))(loadedCategoryInterface, categoryPropertiesInterface);
                    }
                } }
            }
            { JObject jreturnValue = loadedCategoryInterface; JR_pop(&jtry8); return jreturnValue; }
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            jtemp20 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
};


void CategoryLoader_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


