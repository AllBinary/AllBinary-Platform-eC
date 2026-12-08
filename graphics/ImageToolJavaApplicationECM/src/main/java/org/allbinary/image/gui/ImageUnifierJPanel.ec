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
// package org.allbinary.image.gui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "ImageProcessorInputCompositeInterface"
import "LogUtil"
import "CommonStrings"
import "ImageStrings"
import "ImagesRatioUtil"
import "ImageProcessorInput"
import "ImageIconUnique"
import "ImageUnifierProperties"
import "BufferedImage"
import "DefaultListModel"
import "ImageUtil"
import "ImageUnifierUtil"
import "ImageIcon"
import "Icon"
import "JLabel"
import "ImageUnifierCell"
import "CommonPhoneStrings"
import "JScrollPane"
import "JList"
import "JButton"
import "JTextField"
import "Dimension"
import "ActionListener"
import "ActionEvent"
import "PropertyChangeListener"
import "PropertyChangeEvent"
import "KeyAdapter"
import "KeyEvent"
import "GroupLayout"
import "LayoutStyle"
import "File"
import "StringMaker"
import "CommonSeps"
import "StringUtil"
import "ImagePersistanceUtil"
import "FileWrapperUtil"

public class ImageUnifierJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ImageStrings imageStrings;
   ImagesRatioUtil imagesRatioUtil;
   ImageProcessorInput imageProcessorInput;
   ImageIconUnique * icon;
   ImageUnifierProperties imageUnifierProperties;
   BufferedImage result;
   bool isImageFillIn;
   JTextField avgRatioJTextField;
   JTextField cellHeightJTextField;
   JTextField cellRatioJTextField;
   JTextField cellWidthJTextField;
   JTextField columnsJTextField;
   JButton downJButton;
   JButton fudgeItJButton;
   JList imageJList;
   JButton jButton1;
   JButton jButton2;
   JButton jButtonOrder;
   JLabel jLabel1;
   JLabel jLabel2;
   JLabel jLabel3;
   JLabel jLabel4;
   JLabel jLabel5;
   JLabel jLabel6;
   JPanel jPanel1;
   JScrollPane jScrollPane1;
   JScrollPane jScrollPane2;
   JTextField rowsJTextField;
   JButton upJButton;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageProcessorInputCompositeInterface") || JPanel::jimplements(jname);
   }

   void jfields_ImageUnifierJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.imageStrings = ImageStrings_getInstance();
    this.imagesRatioUtil = ImagesRatioUtil_getInstance();
    this.isImageFillIn = true;
   }
   ImageUnifierJPanel jinit_ImageUnifierJPanel_1(ImageProcessorInput imageProcessorInput)
   {
      jinit_JPanel_0();
      jfields_ImageUnifierJPanel();
      {
        this.initComponents();
        this.setImageProcessorInput(imageProcessorInput);
      }
      return this;
   }
   virtual void init()
   {
      BufferedImage jtemp1;
      BufferedImage jtemp2;
      ImageUtil jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ImageProcessorInput imageProcessorInput;
            BufferedImage * bufferedImageArray;
            DefaultListModel defaultListModel;
            imageProcessorInput = this.getImageProcessorInput();
            bufferedImageArray = imageProcessorInput.getBufferedImageArray();
            this.icon = ((ImageIconUnique *) JR_newArray(sizeof(ImageIconUnique), JR_len(bufferedImageArray)));
            defaultListModel = (DefaultListModel { }).jinit_DefaultListModel_0();
            { int index; for (index = 0; index < JR_len(bufferedImageArray); index++) {
                double width;
                double height;
                int newWidth;
                double oldRatio;
                int newHeight;
                BufferedImage iconBufferedImage;
                jtemp1 = bufferedImageArray[index];
                width = jtemp1.getWidth();
                jtemp2 = bufferedImageArray[index];
                height = jtemp2.getHeight();
                newWidth = 52;
                oldRatio = width / height;
                newHeight = ((int) (((double) newWidth) / oldRatio));
                jtemp3 = ImageUtil_getInstance();
                iconBufferedImage = jtemp3.createBufferedImage(bufferedImageArray[index], newWidth, newHeight, true);
                this.icon[index] = (ImageIconUnique { }).jinit_ImageIconUnique_2(iconBufferedImage, index);
                defaultListModel.addElement(this.icon[index]);
            } }
            this.imageJList.setModel(defaultListModel);
            this.updateOnPropertiesChange();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void updateImage_0()
   {
      ImageProcessorInput jtemp4;
      ImageUtil jtemp6;
      ImageUnifierCell jtemp7;
      ImageUnifierCell jtemp8;
      Double jtemp9;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            BufferedImage * bufferedImageArray;
            BufferedImage * tempBufferedImageArray;
            int totalImages;
            double averageRatio;
            JString averageRatioString;
            jtemp4 = this.getImageProcessorInput();
            bufferedImageArray = jtemp4.getBufferedImageArray();
            tempBufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), JR_len(bufferedImageArray)));
            { int index; for (index = 0; index < JR_len(bufferedImageArray); index++) {
                ImageIconUnique indexedImageIcon;
                BufferedImage bufferedImage;
                
                indexedImageIcon = ((ImageIconUnique)(this.imageJList.getModel().getElementAt(index)));
                jtemp7 = this.imageUnifierProperties.getImageUnifierCell();
                jtemp8 = this.imageUnifierProperties.getImageUnifierCell();
                jtemp6 = ImageUtil_getInstance();
                bufferedImage = jtemp6.createBufferedImage(bufferedImageArray[indexedImageIcon.getId()], jtemp7.getWidth(), jtemp8.getHeight(), false);
                tempBufferedImageArray[index] = bufferedImage;
            } }
            totalImages = this.imageUnifierProperties.getRows() * this.imageUnifierProperties.getColumns();
            averageRatio = this.imagesRatioUtil.getAverage((void *)(tempBufferedImageArray), totalImages);
            jtemp9 = (Double { }).jinit_Double_1(averageRatio);
            averageRatioString = jtemp9.toString();
            if (averageRatioString.length() > 4) {
                averageRatioString = averageRatioString.substring_2(0, 4);
            }
            this.avgRatioJTextField.setText(averageRatioString);
            this.fudgeItJButton.setEnabled(false);
            if (!this.imagesRatioUtil.isEqual((void *)(tempBufferedImageArray), totalImages)) {
                if (this.isImageFillIn) {
                    this.fudgeItJButton.setEnabled(true);
                }
            }
            this.updateImage_1((void *)(tempBufferedImageArray));
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("updateImage"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void updateImageWithFudgedImages()
   {
      ImageProcessorInput jtemp10;
      ImageUtil jtemp12;
      ImageUnifierCell jtemp13;
      ImageUnifierCell jtemp14;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            BufferedImage * bufferedImageArray;
            BufferedImage * tempBufferedImageArray;
            int totalImages;
            double averageRatio;
            BufferedImage * fudgedBufferedImageArray;
            jtemp10 = this.getImageProcessorInput();
            bufferedImageArray = jtemp10.getBufferedImageArray();
            tempBufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), JR_len(bufferedImageArray)));
            { int index; for (index = 0; index < JR_len(bufferedImageArray); index++) {
                ImageIconUnique indexedImageIcon;
                BufferedImage bufferedImage;
                
                indexedImageIcon = ((ImageIconUnique)(this.imageJList.getModel().getElementAt(index)));
                jtemp13 = this.imageUnifierProperties.getImageUnifierCell();
                jtemp14 = this.imageUnifierProperties.getImageUnifierCell();
                jtemp12 = ImageUtil_getInstance();
                bufferedImage = jtemp12.createBufferedImage(bufferedImageArray[indexedImageIcon.getId()], jtemp13.getWidth(), jtemp14.getHeight(), false);
                tempBufferedImageArray[index] = bufferedImage;
            } }
            totalImages = this.imageUnifierProperties.getRows() * this.imageUnifierProperties.getColumns();
            averageRatio = this.imagesRatioUtil.getAverage((void *)(tempBufferedImageArray), totalImages);
            fudgedBufferedImageArray = this.imagesRatioUtil.fudge_3((void *)(tempBufferedImageArray), totalImages, averageRatio);
            this.updateImage_1((void *)(fudgedBufferedImageArray));
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("updateImageWithFudgedImages"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void updateImage_1(BufferedImage * tempBufferedImageArray)
   {
      ImageUnifierUtil jtemp15;
        Icon image;
        JLabel label;
        jtemp15 = ImageUnifierUtil_getInstance();
        this.result = jtemp15.getImage((void *)(tempBufferedImageArray), this.imageUnifierProperties);
        image = (ImageIcon { }).jinit_ImageIcon_1(this.result);
        label = (JLabel { }).jinit_JLabel_1(image);
        
        this.jScrollPane2.getViewport().add(label);
        this.updateUI();
   }
   void updateOnPropertiesChange()
   {
      Double jtemp21;
        
        
        
        
        if (this.rowsJTextField.getText().length() > 0 && this.columnsJTextField.getText().length() > 0 && this.cellWidthJTextField.getText().length() > 0 && this.cellHeightJTextField.getText().length() > 0) {
            ImageUnifierCell imageUnifierCell;
            double cellRatio;
            JString cellRatioString;
            this.imageUnifierProperties = (ImageUnifierProperties { }).jinit_ImageUnifierProperties_0();
            this.imageUnifierProperties.setRows((Integer { }).jinit_Integer_1_String(this.rowsJTextField.getText()));
            this.imageUnifierProperties.setColumns((Integer { }).jinit_Integer_1_String(this.columnsJTextField.getText()));
            imageUnifierCell = (ImageUnifierCell { }).jinit_ImageUnifierCell_2((Integer { }).jinit_Integer_1_String(this.cellWidthJTextField.getText()), (Integer { }).jinit_Integer_1_String(this.cellHeightJTextField.getText()));
            this.imageUnifierProperties.setImageUnifierCell(imageUnifierCell);
            cellRatio = (((double) imageUnifierCell.getWidth()) / imageUnifierCell.getHeight());
            jtemp21 = (Double { }).jinit_Double_1(cellRatio);
            cellRatioString = jtemp21.toString();
            if (cellRatioString.length() > 4) {
                cellRatioString = cellRatioString.substring_2(0, 4);
            }
            this.cellRatioJTextField.setText(cellRatioString);
            this.updateImage_0();
        }
   }
   void initComponents()
   {
        CommonPhoneStrings commonPhoneStrings;
        GroupLayout jPanel1Layout;
        GroupLayout layout;
        commonPhoneStrings = CommonPhoneStrings_getInstance();
        this.jScrollPane1 = (JScrollPane { }).jinit_JScrollPane_0();
        this.imageJList = (JList { }).jinit_JList_0();
        this.jScrollPane2 = (JScrollPane { }).jinit_JScrollPane_0();
        this.jPanel1 = (JPanel { }).jinit_JPanel_0();
        this.jButton1 = (JButton { }).jinit_JButton_0();
        this.upJButton = (JButton { }).jinit_JButton_0();
        this.downJButton = (JButton { }).jinit_JButton_0();
        this.fudgeItJButton = (JButton { }).jinit_JButton_0();
        this.jLabel2 = (JLabel { }).jinit_JLabel_0();
        this.columnsJTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.rowsJTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel3 = (JLabel { }).jinit_JLabel_0();
        this.cellWidthJTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel4 = (JLabel { }).jinit_JLabel_0();
        this.cellHeightJTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel5 = (JLabel { }).jinit_JLabel_0();
        this.cellRatioJTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel6 = (JLabel { }).jinit_JLabel_0();
        this.avgRatioJTextField = (JTextField { }).jinit_JTextField_0();
        this.jButton2 = (JButton { }).jinit_JButton_0();
        this.jButtonOrder = (JButton { }).jinit_JButton_0();
        this.setMinimumSize((Dimension { }).jinit_Dimension_2(500, 375));
        this.setPreferredSize((Dimension { }).jinit_Dimension_2(0, 0));
        this.imageJList.setMinimumSize((Dimension { }).jinit_Dimension_2(50, 0));
        this.jScrollPane1.setViewportView(this.imageJList);
        this.jButton1.setText(JR_lit("Save"));
        this.jButton1.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.upJButton.setText(JR_lit("Up"));
        this.upJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.downJButton.setText(JR_lit("Down"));
        this.downJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.fudgeItJButton.setText(JR_lit("Fudge It!"));
        this.fudgeItJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel2.setText(JR_lit("Columns:"));
        this.columnsJTextField.setText(commonPhoneStrings.TWO);
        this.columnsJTextField.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.columnsJTextField.addPropertyChangeListener(null /* Java anonymous class of PropertyChangeListener: not converted */);
        this.columnsJTextField.addKeyListener(null /* Java anonymous class of KeyAdapter: not converted */);
        this.jLabel1.setText(JR_lit("Rows:"));
        this.rowsJTextField.setText(commonPhoneStrings.TWO);
        this.rowsJTextField.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel3.setText(JR_lit("Cell Width:"));
        this.cellWidthJTextField.setText(JR_lit("200"));
        this.cellWidthJTextField.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel4.setText(JR_lit("Cell Height:"));
        this.cellHeightJTextField.setText(JR_lit("150"));
        this.cellHeightJTextField.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel5.setText(JR_lit("Cell Ratio:"));
        this.cellRatioJTextField.setEditable(false);
        this.jLabel6.setText(JR_lit("Avg Image Ratio:"));
        this.avgRatioJTextField.setEditable(false);
        this.jButton2.setText(this.commonStrings.UPDATE);
        this.jButton2.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jButtonOrder.setText(JR_lit("Order"));
        this.jButtonOrder.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        jPanel1Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(GroupLayout_Alignment.TRAILING, jPanel1Layout.createSequentialGroup().addContainerGap().addGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.TRAILING).addComponent(this.jButton1, GroupLayout_DEFAULT_SIZE, 151, Short_MAX_VALUE).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.upJButton, GroupLayout_PREFERRED_SIZE, 71, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 10, Short_MAX_VALUE).addComponent(this.downJButton, GroupLayout_PREFERRED_SIZE, 70, GroupLayout_PREFERRED_SIZE)).addComponent(this.fudgeItJButton, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, 151, Short_MAX_VALUE).addGroup(GroupLayout_Alignment.LEADING, jPanel1Layout.createSequentialGroup().addComponent(this.jLabel3).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 99, GroupLayout_PREFERRED_SIZE)).addGroup(GroupLayout_Alignment.LEADING, jPanel1Layout.createSequentialGroup().addComponent(this.jLabel4).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 96, GroupLayout_PREFERRED_SIZE)).addComponent(this.avgRatioJTextField, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, 151, Short_MAX_VALUE).addComponent(this.jLabel6, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, 151, Short_MAX_VALUE).addComponent(this.cellRatioJTextField, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, 151, Short_MAX_VALUE).addComponent(this.jLabel5, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, 151, Short_MAX_VALUE).addComponent(this.cellHeightJTextField, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, 151, Short_MAX_VALUE).addComponent(this.cellWidthJTextField, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, 151, Short_MAX_VALUE).addComponent(this.jButton2, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, 151, Short_MAX_VALUE).addGroup(GroupLayout_Alignment.LEADING, jPanel1Layout.createSequentialGroup().addGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.jLabel2).addComponent(this.jLabel1)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.rowsJTextField, GroupLayout_DEFAULT_SIZE, 103, Short_MAX_VALUE).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.columnsJTextField, GroupLayout_DEFAULT_SIZE, 102, Short_MAX_VALUE).addGap(1, 1, 1)))).addComponent(this.jButtonOrder, GroupLayout_DEFAULT_SIZE, 151, Short_MAX_VALUE)).addContainerGap()));
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addContainerGap().addComponent(this.jButton1).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.upJButton).addComponent(this.downJButton)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jButtonOrder).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.fudgeItJButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel2).addComponent(this.columnsJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.rowsJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel3).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.cellWidthJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel4).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.cellHeightJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jButton2).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel5).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, GroupLayout_DEFAULT_SIZE, Short_MAX_VALUE).addComponent(this.cellRatioJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addGap(7, 7, 7).addComponent(this.jLabel6).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.avgRatioJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addGap(66, 66, 66)));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jScrollPane1, GroupLayout_PREFERRED_SIZE, 84, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jScrollPane2, GroupLayout_DEFAULT_SIZE, 527, Short_MAX_VALUE)));
        
        
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(GroupLayout_Alignment.TRAILING, layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_Alignment.TRAILING).addComponent(this.jPanel1, GroupLayout_Alignment.LEADING, 0, 445, Short_MAX_VALUE).addComponent(this.jScrollPane2, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, 445, Short_MAX_VALUE).addComponent(this.jScrollPane1, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, 445, Short_MAX_VALUE)).addContainerGap()));
   }
   void jButton2ActionPerformed(ActionEvent evt)
   {
        this.updateOnPropertiesChange();
   }
   void columnsJTextFieldKeyPressed(KeyEvent evt)
   {
   }
   void columnsJTextFieldKeyTyped(KeyEvent evt)
   {
   }
   void columnsJTextFieldPropertyChange(PropertyChangeEvent evt)
   {
   }
   void fudgeItJButtonActionPerformed(ActionEvent evt)
   {
        this.updateImageWithFudgedImages();
   }
   void cellHeightJTextFieldActionPerformed(ActionEvent evt)
   {
        this.updateOnPropertiesChange();
   }
   void cellWidthJTextFieldActionPerformed(ActionEvent evt)
   {
        this.updateOnPropertiesChange();
   }
   void columnsJTextFieldActionPerformed(ActionEvent evt)
   {
        this.updateOnPropertiesChange();
   }
   void rowsJTextFieldActionPerformed(ActionEvent evt)
   {
        this.updateOnPropertiesChange();
   }
   void jButton1ActionPerformed(ActionEvent evt)
   {
      StringMaker jtemp106;
      StringMaker jtemp107;
      StringMaker jtemp108;
      StringMaker jtemp109;
      StringMaker jtemp110;
      StringMaker jtemp111;
      StringMaker jtemp112;
      StringMaker jtemp113;
      CommonSeps jtemp114;
      StringUtil jtemp115;
      ImagePersistanceUtil jtemp116;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            File * fileArray;
            File file;
            JString filePath;
            int extensionIndex;
            File outputFile;
            fileArray = this.imageProcessorInput.getFiles();
            file = fileArray[0];
            filePath = file.getAbsolutePath();
            extensionIndex = filePath.indexOf_1(this.imageStrings.PNG_EXTENSION);
            jtemp114 = CommonSeps_getInstance();
            jtemp113 = (StringMaker { }).jinit_StringMaker_0();
            jtemp112 = jtemp113.append(filePath.substring_2(0, extensionIndex));
            jtemp111 = jtemp112.append(jtemp114.UNDERSCORE);
            jtemp110 = jtemp111.appendint(((int) this.imageUnifierProperties.getColumns()));
            jtemp109 = jtemp110.append(JR_lit("_By_"));
            jtemp108 = jtemp109.appendint(((int) this.imageUnifierProperties.getRows()));
            jtemp107 = jtemp108.append(JR_lit("_Unified"));
            jtemp106 = jtemp107.append(this.imageStrings.PNG_EXTENSION);
            filePath = jtemp106.toString();
            jtemp115 = StringUtil_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("New File Path: ")), JR_ofString(filePath)), this, jtemp115.EMPTY_STRING);
            outputFile = (File { }).jinit_File_1(filePath);
            jtemp116 = ImagePersistanceUtil_getInstance();
            jtemp116.saveWithBatik(FileWrapperUtil_wrapFile(outputFile), this.result);
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("jButton1ActionPerformed"), e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   void downJButtonActionPerformed(ActionEvent evt)
   {
        int index;
        DefaultListModel defaultListModel;
        index = this.imageJList.getSelectedIndex();
        defaultListModel = ((DefaultListModel)(this.imageJList.getModel()));
        if (index >= 0 && index + 1 < defaultListModel.size()) {
            ImageIconUnique indexedImageIcon;
            indexedImageIcon = ((ImageIconUnique)(defaultListModel.remove(index)));
            defaultListModel.insertElementAt(indexedImageIcon, index + 1);
            this.imageJList.setSelectedIndex(index + 1);
            this.updateImage_0();
        }
   }
   void upJButtonActionPerformed(ActionEvent evt)
   {
        int index;
        index = this.imageJList.getSelectedIndex();
        if (index > 0) {
            DefaultListModel defaultListModel;
            ImageIconUnique indexedImageIcon;
            defaultListModel = ((DefaultListModel)(this.imageJList.getModel()));
            indexedImageIcon = ((ImageIconUnique)(defaultListModel.remove(index)));
            defaultListModel.insertElementAt(indexedImageIcon, index - 1);
            this.imageJList.setSelectedIndex(index - 1);
            this.updateImage_0();
        }
   }
   void jButtonOrderActionPerformed(ActionEvent evt)
   {
        DefaultListModel defaultListModel;
        int size;
        int last;
        defaultListModel = ((DefaultListModel)(this.imageJList.getModel()));
        size = defaultListModel.size();
        last = size - 1;
        { int index; for (index = last; index >= 0; index--) {
            ImageIconUnique indexedImageIcon;
            indexedImageIcon = ((ImageIconUnique)(defaultListModel.remove(last)));
            defaultListModel.insertElementAt(indexedImageIcon, last - index);
        } }
        if (size > 0) {
            this.imageJList.setSelectedIndex(0);
            this.updateImage_0();
        }
   }
   virtual ImageProcessorInput getImageProcessorInput()
   {
        return this.imageProcessorInput;
   }
   virtual void setImageProcessorInput(ImageProcessorInput imageProcessorInput)
   {
        this.imageProcessorInput = imageProcessorInput;
        this.init();
   }
};


void ImageUnifierJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


