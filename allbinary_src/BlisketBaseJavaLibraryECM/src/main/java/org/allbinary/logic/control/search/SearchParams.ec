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
// package org.allbinary.logic.control.search
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HashMap"
import "StdUtil"
import "SearchData"
import "HttpServletRequest"
import "ModDomHelper"
import "Node"
import "Document"
import "Set"
import "ToDomHelper"

public class SearchParams : JObject
{
public:
   HashMap columnsAndSearchValues;
   JString order;
   JString sortBy;
   JString listLength;
   JString startPage;
   JString endPage;
   SearchParams jinit_SearchParams_1(HttpServletRequest request)
   {
      StdUtil jtemp1;
      jinit_JObject_0();
      {
        JString page;
        int index;
        JString columnName;
        JString columnValue;
        jtemp1 = StdUtil_getInstance();
        this.columnsAndSearchValues = jtemp1.createHashMap();
        this.setLength(request.getParameter((SearchData_jclinit(), SearchData_LENGTH)));
        this.setOrder(request.getParameter((SearchData_jclinit(), SearchData_ORDER)));
        page = request.getParameter((SearchData_jclinit(), SearchData_PAGE));
        this.setStartPage(page);
        this.setEndPage(page);
        this.setSortBy(request.getParameter((SearchData_jclinit(), SearchData_SORTBY)));
        index = 0;
        columnName = request.getParameter(JR_concat(JR_ofString((SearchData_jclinit(), SearchData_COLUMNNAME)), JR_ofString(JR_lit("[0]"))));
        columnValue = request.getParameter(JR_concat(JR_ofString((SearchData_jclinit(), SearchData_COLUMNVALUE)), JR_ofString(JR_lit("[0]"))));
        while (columnName != null) {
            this.add(columnName, columnValue);
            index++;
            columnName = request.getParameter(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString((SearchData_jclinit(), SearchData_COLUMNNAME)), JR_ofString(JR_lit("[")))), JR_ofInt(index))), JR_ofString(JR_lit("]"))));
            columnValue = request.getParameter(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString((SearchData_jclinit(), SearchData_COLUMNVALUE)), JR_ofString(JR_lit("[")))), JR_ofInt(index))), JR_ofString(JR_lit("]"))));
        }
      }
      return this;
   }
   virtual void add(JString column, JString value)
   {
        this.columnsAndSearchValues.put(column, value);
   }
   virtual void setOrder(JString value)
   {
        this.order = value;
   }
   virtual void setSortBy(JString value)
   {
        this.sortBy = value;
   }
   virtual void setLength(JString value)
   {
        this.listLength = value;
   }
   virtual void setStartPage(JString value)
   {
        this.startPage = value;
   }
   virtual void setEndPage(JString value)
   {
        this.endPage = value;
   }
   virtual HashMap get_()
   {
        return this.columnsAndSearchValues;
   }
   virtual JString getOrder()
   {
        return this.order;
   }
   virtual JString getSortBy()
   {
        return this.sortBy;
   }
   virtual JString getLength()
   {
        return this.listLength;
   }
   virtual Integer getLengthInt()
   {
        if (this.listLength != null) {
            return (Integer { }).jinit_Integer_1_String(this.listLength);
        } else {
            return (Integer { }).jinit_Integer_1(0);
        }
   }
   virtual JString getStartPage()
   {
        return this.startPage;
   }
   virtual JString getEndPage()
   {
        return this.endPage;
   }
   virtual Integer getStartPageInt()
   {
        if (this.startPage != null) {
            return (Integer { }).jinit_Integer_1_String(this.startPage);
        } else {
            return (Integer { }).jinit_Integer_1(0);
        }
   }
   virtual Integer getEndPageInt()
   {
        if (this.endPage != null) {
            return (Integer { }).jinit_Integer_1_String(this.endPage);
        } else {
            return (Integer { }).jinit_Integer_1(0);
        }
   }
   virtual Node getParamsNode(Document document)
   {
        Node paramsNode;
        paramsNode = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (SearchData_jclinit(), SearchData_PARAMS), (SearchData_jclinit(), SearchData_PARAMS));
        paramsNode.appendChild(this.getFieldsNode(document));
        paramsNode.appendChild(this.getOrderNode(document));
        paramsNode.appendChild(this.getSortByNode(document));
        paramsNode.appendChild(this.getLengthNode(document));
        return paramsNode;
   }
   Node getFieldsNode(Document document)
   {
      Integer jtemp2;
        Node fieldsNode;
        JObject set_;
        JObject * searchValueArray;
        int size;
        jtemp2 = (Integer { }).jinit_Integer_1(this.columnsAndSearchValues.size());
        fieldsNode = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (SearchData_jclinit(), SearchData_FIELDS), jtemp2.toString());
        set_ = this.columnsAndSearchValues.keySet();
        searchValueArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
        size = JR_len(searchValueArray);
        { int index; for (index = 0; index < size; index++) {
            JString key;
            JString searchValue;
            key = ((JString)(searchValueArray[index]));
            searchValue = ((JString)(this.columnsAndSearchValues.get_(key)));
            fieldsNode.appendChild(ModDomHelper_createNameValueNodes_4_DocumentStringStringString(document, (SearchData_jclinit(), SearchData_FIELD), key, ToDomHelper_convertNull(searchValue)));
        } }
        return fieldsNode;
   }
   Node getOrderNode(Document document)
   {
        return ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (SearchData_jclinit(), SearchData_ORDER), ToDomHelper_convertNull(this.getOrder()));
   }
   Node getSortByNode(Document document)
   {
        return ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (SearchData_jclinit(), SearchData_SORTBY), ToDomHelper_convertNull(this.getSortBy()));
   }
   Node getLengthNode(Document document)
   {
        return ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (SearchData_jclinit(), SearchData_LENGTH), ToDomHelper_convertNull(this.getLength()));
   }
};


void SearchParams_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


