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
// package org.allbinary.business.user.commerce.inventory.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Validation"
import "LogUtil"
import "ItemInterface"
import "AbSqlData"
import "StringValidationUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Document"
import "Node"

public class BasicItemValidation : Validation
{
public:
   LogUtil logUtil;
   int MAXWEIGHT;
   int MAXPRICE;
   JObject itemInterface;

   void jfields_BasicItemValidation()
   {
    this.logUtil = LogUtil_getInstance();
    this.MAXWEIGHT = 14;
    this.MAXPRICE = 14;
   }
   BasicItemValidation jinit_BasicItemValidation_1(JObject itemInterface)
   {
      jinit_Validation_0();
      jfields_BasicItemValidation();
      {
        this.itemInterface = itemInterface;
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp36;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            StringValidationUtil stringValidationUtil;
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            stringValidationUtil = StringValidationUtil_getInstance();
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)))) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)))) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)))) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)).length() > this.MAXWEIGHT) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)))) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getEnabled"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getEnabled"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getEnabled"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNewOrUsed"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNewOrUsed"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNewOrUsed"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSummary"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSummary"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSummary"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDescription"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDescription"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDescription"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getKeywords"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getKeywords"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getKeywords"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getType"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getType"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getType"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            if (((Money)((void * (*)(void *))JR_method(this.itemInterface, "getPrice"))(this.itemInterface)) == null || !((Money)((void * (*)(void *))JR_method(this.itemInterface, "getPrice"))(this.itemInterface)).isValid()) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCustoms"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCustoms"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCustoms"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getGroups"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getGroups"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getGroups"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getOptions"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getOptions"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getOptions"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getPermissions"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getPermissions"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getPermissions"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSpecials"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSpecials"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSpecials"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp36 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp36.SQLTAGSERROR)) {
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
      LogConfigTypeFactory jtemp72;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            StringValidationUtil stringValidationUtil;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Id is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            stringValidationUtil = StringValidationUtil_getInstance();
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)))) {
                stringBuffer.append(JR_lit("Id is invalid. Must be > 0.<br />"));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Number of items is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)))) {
                stringBuffer.append(JR_lit("Number of items value is not a valid number.<br />"));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Number in baskets is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)))) {
                stringBuffer.append(JR_lit("In Baskets value is not a valid number.<br />"));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)).length() > this.MAXWEIGHT) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Weight value is invalid. Must be < ")), JR_ofInt(this.MAXWEIGHT))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)))) {
                stringBuffer.append(JR_lit("Weight value is not a valid number.<br />"));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getEnabled"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getEnabled"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getEnabled"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("For Sale value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXSTRING)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNewOrUsed"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNewOrUsed"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNewOrUsed"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("New Or Used value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXSTRING)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSummary"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSummary"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSummary"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Summary value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXSTRING)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDescription"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDescription"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDescription"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Description value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXBLOB)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getKeywords"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getKeywords"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getKeywords"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Keywords value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXSTRING)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Category value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXSTRING)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getType"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getType"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getType"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Type value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXSTRING)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            
            if (((Money)((void * (*)(void *))JR_method(this.itemInterface, "getPrice"))(this.itemInterface)) == null || !((Money)((void * (*)(void *))JR_method(this.itemInterface, "getPrice"))(this.itemInterface)).isValid()) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Price value is invalid. Must be < ")), JR_ofInt(this.MAXPRICE))), JR_ofString(JR_lit(" and > 0 in length.<br />"))));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCustoms"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCustoms"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCustoms"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Custom items value is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Downloadable item value is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getGroups"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getGroups"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getGroups"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Group item value is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getOptions"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getOptions"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getOptions"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Option item value is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getPermissions"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getPermissions"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getPermissions"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Permission item value is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            
            
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSpecials"))(this.itemInterface)) == null || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSpecials"))(this.itemInterface)).length() < 1 || ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSpecials"))(this.itemInterface)).length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Special item value is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp72 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp72.SQLTAGSERROR)) {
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
};


void BasicItemValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


