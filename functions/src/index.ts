import * as functions from 'firebase-functions';
import * as admin from 'firebase-admin';
import * as algoliasearch from 'algoliasearch';

admin.initializeApp();
const db = admin.firestore();

const algoliaClient = algoliasearch(functions.config().algolia.appid, functions.config().algolia.apikey);

const collectionIndexName = 'exercise_Name';
const collectionIndex = algoliaClient.initIndex(collectionIndexName);

export const sendExercisesToAlgolia = functions.https.onRequest(async (req, res) => {
    const algoliaRecords: any[] = [];
    const querySnapshot = await db.collection('exercises').get();

    querySnapshot.docs.forEach(doc => {
        const exercise = doc.data();

        const record = {
            objectID: doc.id,
            name: exercise.name,
            category: exercise.category,
            muscles: exercise.muscles,
            description: exercise.description,
        };

        algoliaRecords.push(record);
    });

    collectionIndex.saveObjects(algoliaRecords, (err, task) => {
        if (err == null) {
            res.status(200).send("exercises was indexed to Algolia successfully.");    
        } else {
            res.status(200).send(err);
        }
    });

})
