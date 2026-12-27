;; MIT License
;;
;; Copyright (c) 2025 Rabina Poudyal
;; Copyright (c) 2025-2026 Benson Muite
;; Copyright (c) 2026 Bonface Kabiru
;; Copyright (c) 2026 John Adjei
;;
;; Permission is hereby granted, free of charge, to any person obtaining a copy
;; of this software and associated documentation files (the "Software"), to deal
;; in the Software without restriction, including without limitation the rights
;; to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
;; copies of the Software, and to permit persons to whom the Software is
;; furnished to do so, subject to the following conditions:
;;
;; The above copyright notice and this permission notice shall be included in all
;; copies or substantial portions of the Software.
;;
;; THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
;; IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
;; FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
;; AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
;; LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
;; OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
;; SOFTWARE.

(use-modules (haunt asset)
             (haunt page)
             (haunt builder blog)
             (haunt builder atom)
             (haunt builder assets)
	         (haunt builder flat-pages)
             (haunt builder redirects)
             (haunt builder rss)
	         (haunt html)
	         (haunt reader)
             (haunt reader skribe)
             (haunt reader texinfo)
             (haunt reader commonmark)
             (haunt site)
	         (haunt utils))

(define agoezero-theme
  (theme #:name "agoezero-theme"
         #:layout
         (lambda (site title body)
           `((doctype "html")
             (head
              (meta (@ (charset "utf-8")))
	      (link (@ (rel "stylesheet")
               (type "text/css")
               (href "static/css/style.css")))
              (title ,title))
             (body
              (div (@ (class "container"))
                    ,body))))))

(define (static-page title file-name body)
  (lambda (site posts)
    (make-page file-name
               (with-layout agoezero-theme site title body)
               sxml->html)))

(define home-page
  (static-page "Tomato Leaf Disease Detector" "index.html"
    `((main (@ (class "wrap"))
	    (div (@ (class "eyebrow"))
		(ul (@ (class "horizontal-nav")) 
                    (li "Agriculture research")
                    (li "Machine learning")
                    (li "Edge AI")))

      (h1 "Tomato Leaf Disease Detector")
      (p (@ (class "lead"))
	 "An experimental image-classification application "
          "written in Scheme using LambdaNative.")

      (section (@ (class "panel"))
         (h2 "About")
         (p "Tomato Leaf Disease Detector is an experimental "
	     "image-classification application that uses a lightweight "
	     "convolutional neural network (CNN) to identify tomato leaf"
	     "diseases represented in its training dataset.")  
	 (p "Tomato Leaf Disease Detector is an experimental "
	    "image-classification application that uses a lightweight "
	    "convolutional neural network (CNN) to identify tomato leaf diseases"
	    "represented in its training dataset."))

      (section (@ (class "panel"))
        (h2 "Features")
        (ul
          (li "Classifies tomato leaf images into disease categories represented "
	      "in the training dataset.")
          (li "Uses a custom-trained, lightweight CNN.")
          (li "Runs image classification locally, without requiring a continuous "
	      "internet connection.")
	  (li "Converts the trained model for lightweight inference with TinyMaix.")
          (li "Supports mobile and other resource-constrained devices.")))


     (section (@ (class "panel"))
       (h2 "Dataset")

       (p "The model was trained using the "
          (a (@ (href "https://www.kaggle.com/datasets/responsibleailab/crop-disease-ghana"))
             "Crop Disease Ghana Dataset by Responsible AI Lab on Kaggle")
          ".")
       (p "The dataset covers these categories:"
         (ul
	   (li "Early Blight")
           (li "Fosarium")
           (li "Healthy")
           (li "Late Blight")
           (li "Leaf curl")
           (li "Mosaic")
           (li "Septoria")))

      (p "Classification results are limited to the dataset and categories "
         "used during training."))

     (section (@ (class "panel"))
       (h2 "Model and deployment")

       (p "The model-development workflow involves:"
         (ul
           (li "Training a CNN using the skin disease image dataset.")
           (li "Converting the trained model to TensorFlow Lite format.")
           (li "Converting the quantized model for TinyMaix.")
           (li "Integrating the model into the LambdaNative application.")))

      (p "The architecture uses three convolutional layers with strided "
         "convolutions, global average pooling, and 1×1 convolutional layers "
         "for classification."))

     (section (@ (class "panel"))
      (h2 "Download")
      (ul
       (li
	 (p (@ (class "button"))
          (a 
           (@ (href "TomatoDiseaseClassifier-1.1-android-api28.apk")
               (download "TomatoDiseaseClassifier-1.1-android-api28.apk"))
            "Download TomatoDiseaseClassifier for Android (APK)")))

       (li
         (p (@ (class "button"))
          (a (@ (href "https://github.com/bkmgit/tomato-disease-ghana"))
                 "Source code on GitHub")))
      ))

     (section (@ (class "panel"))
      (h2 "Technology stack")
      (ul
	(li "Scheme: Application development with LambdaNative")
	(li "C: Native application and inference integration")
	(li "Python: Model training and conversion utilities")
	(li "TensorFlow / Keras: Model development and training")
	(li "TensorFlow Lite: Model conversion and quantization")
	(li "TinyMaix: Lightweight neural-network inference")))

     (section (@ (class "panel"))
       (h2 "Third-party software")
       (h3 "DemoCamera")
       (p "Portions of this project are based on DemoCamera, originally "
          "developed at the University of British Columbia.")

       (h3 "TinyMaix")
       (p "This project uses the TinyMaix library. TinyMaix is distributed "
          "under the Apache License 2.0. See the relevant third-party licensing "
          "information for details."))

      (h2 "Support")
      (p "This work is supported by the "
         (a (@ (href "https://nlnet.nl/")) "NLnet Foundation")
         " through the "
         (a (@ (href "https://nlnet.nl/project/F-Droid-LambdaNative/"))
            "LambdaNative F-Droid integration project")
         ".")
      (p  (img (@ (src "static/images/NLnetLogo.png"))))

      (h2 "Disclaimer")

      (p "This application is intended for educational, research, and "
	 "experimental purposes only. Consult a "
	 "qualified plant pathologist for the assessment and "
	 "diagnosis of tomato leaf disesase conditions.")

      (h2 "License")

      (p "This project is licensed under the BSD 2-Clause License. "
	 "See the "
	 (a (@ (href "https://github.com/bkmgit/tomato-disease-ghana/blob/main/LICENSE"))
	    "LICENSE")
	 " file for details.")

      (footer
	(ul (@ (class "horizontal-nav")) 
	  (li "Open Source")
	  (li "AI for Good")
	  (li "Built in Ghana")))

      ))))

(site #:title "Skin Disease Detector"
      #:domain "agoezero.github.io"
      #:build-directory "build"
      #:default-metadata
      '((author . "John Adjei"))
      #:readers (list commonmark-reader texinfo-reader skribe-reader sxml-reader html-reader)
      #:builders (list (blog)
		       home-page
                       (atom-feed)
                       (atom-feeds-by-tag)
                       (rss-feed)
		       (static-directory "static")))
